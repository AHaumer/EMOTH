within EMOTH.Brakes.Components;
model SmoothBrake
  "Brake without a locked state: friction torque depends smoothly on speed"
  extends Modelica.Mechanics.Rotational.Interfaces.PartialElementaryTwoFlangesAndSupport2;
  parameter Modelica.Units.SI.Distance cgeo = 1
    "Geometry constant, as in the MSL Brake";
  parameter Modelica.Units.SI.Force fn_max = 0
    "Maximum normal force, as in the MSL Brake";
  parameter Modelica.Units.SI.CoefficientOfFriction mu = 0.5 "Friction coefficient";
  parameter Modelica.Units.SI.AngularVelocity w0=1
    "Speed below which the friction torque is reduced towards zero"
    annotation (Dialog(tab="Advanced"));
  parameter Real pexp=0.01 "Parameter for exponential regularization"
    annotation(Dialog(tab="Advanced"));
  extends Modelica.Thermal.HeatTransfer.Interfaces.PartialElementaryConditionalHeatPortWithoutT;
  Modelica.Units.SI.Angle phi
    "Angle between shaft flanges (flange_a, flange_b) and support";
  Modelica.Units.SI.AngularVelocity w
    "Absolute angular velocity of flange_a and flange_b";
  Modelica.Units.SI.Force fn "Normal force (with regularization)";
  Modelica.Units.SI.Torque tau "Brake friction torque";
  Modelica.Blocks.Interfaces.RealInput f_normalized
    "Normalized force signal 0..1 (normal force = fn_max*f_normalized; brake is active if > 0)"
    annotation (Placement(transformation(origin={0,110}, extent={{20,-20},{-20,20}}, rotation=90)));
equation
  flange_b.phi = flange_a.phi;
  phi = flange_a.phi - phi_support;
  w = der(phi);
  fn = fn_max*f_normalized*(2/(1 + Modelica.Math.exp(-w/(pexp*w0)))-1);
  tau = cgeo*mu*fn;
  flange_a.tau + flange_b.tau - tau = 0;
  lossPower = tau*w;
  annotation (Icon(graphics={
      Polygon(  lineColor={192,192,192},
        fillColor={192,192,192},
        fillPattern=FillPattern.Solid,
        points={{-39,-55},{-39,-90},{35,-90},{35,-55},{31,-55},{31,-86},{-35,-86},
              {-35,-55},{-39,-55}}),
      Rectangle(  lineColor={64,64,64},
        fillColor={192,192,192},
        fillPattern=FillPattern.HorizontalCylinder,
        extent={{-102,-10},{-22,10}}),
      Rectangle(  lineColor={64,64,64},
        fillColor={255,255,255},
        fillPattern=FillPattern.HorizontalCylinder,
        extent={{-22,-60},{18,60}},
        radius=10.0),
      Rectangle(  lineColor={64,64,64},
        extent={{-22,-60},{18,60}},
        radius=10.0),
      Rectangle(  lineColor={64,64,64},
        fillColor={192,192,192},
        fillPattern=FillPattern.HorizontalCylinder,
        extent={{18,-10},{98,10}}),
      Polygon(  lineColor={0,0,127},
        fillColor={0,0,127},
        fillPattern=FillPattern.Solid,
        points={{38,-40},{68,-30},{68,-50},{38,-40}}),
      Rectangle(  fillPattern=FillPattern.Solid,
        extent={{28,-55},{38,-25}}),
      Polygon(  lineColor={0,0,127},
        fillColor={0,0,127},
        fillPattern=FillPattern.Solid,
        points={{-42,-40},{-72,-30},{-72,-50},{-42,-40}}),
      Rectangle(  fillPattern=FillPattern.Solid,
        extent={{-42,-55},{-32,-25}}),
      Line(  points={{-2,90},{78,70},{78,-40},{68,-40}},
        color={0,0,127}),
      Line(  points={{-2,90},{-82,70},{-82,-40},{-72,-40}},
        color={0,0,127}),
      Text(  textColor={0,0,255},
        extent={{-150,-160},{150,-120}},
        textString="%name")}), Documentation(info="<html>
<p>
This component models a <strong>brake</strong>, i.e., a component where a frictional
torque is acting between the housing and a shaft (with two flanges) and a controlled normal
force presses the flange to the housing in order to increase friction.
The normal force fn has to be provided as input signal f_normalized in a normalized form (0 &le; f_normalized &le; 1),
fn = fn_max*f_normalized, where fn_max has to be provided as parameter.
The normalized force is regularized depending on shaft speed <code>w</code> to achieve a smooth behaviour. 
</p>
<p>
The friction torque <code>tau</code> is a function of the (constant) friction coefficient <code>mu</code>,
of the normal force <code>fn</code>, and of a geometry constant <code>cgeo</code> which takes into
account the geometry of the device and the assumptions on the friction distributions:
</p>
<blockquote><pre>
frictional_torque = <strong>cgeo</strong> * <strong>mu</strong> * <strong>fn</strong>
</pre></blockquote>
<p>
   Typical values of coefficients of friction <strong>mu</strong>:
</p>
<ul>
  <li>0.2&nbsp;&hellip;&nbsp;0.4 for dry operation,</li>
  <li>0.05&nbsp;&hellip;&nbsp;0.1 when operating in oil.</li>
</ul>
<p>
   When plates are pressed together, where <strong>ri</strong> is the inner radius,
   <strong>ro</strong> is the outer radius and <strong>N</strong> is the number of friction interfaces,
   the geometry constant is calculated in the following way under the
   assumption of a uniform rate of wear at the interfaces:
</p>
<blockquote><pre>
<strong>cgeo</strong> = <strong>N</strong>*(<strong>r0</strong> + <strong>ri</strong>)/2
</pre></blockquote>
</html>"));
end SmoothBrake;
