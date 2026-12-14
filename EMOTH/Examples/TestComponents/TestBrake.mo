within EMOTH.Examples.TestComponents;
model TestBrake "Friction brake"
  extends Modelica.Icons.Example;
  import Modelica.Units.SI;
  import Modelica.Constants.pi;
  parameter SI.Inertia JL=1 "Load inertia";
  parameter SI.AngularVelocity w0(displayUnit="rpm")=2*pi*1500/60 "Initial rotational speed";
  parameter SI.Energy Ekin=JL*w0^2/2 "Initial kinetic energy";
  parameter SI.TemperatureDifference dT=40 "Temperature rise during one braking process";
  parameter SI.HeatCapacity Ctherm=Ekin/dT "Thermal capacitance";
  parameter SI.Torque tau_max=40 "Max. braking torque";
  parameter SI.Force fn_max=100 "Max. brake operation force";
  parameter Real cgeo=tau_max/(mu*fn_max);
  parameter Real mu=0.4 "Friction coefficient";
  EMOTH.Brakes.Components.SmoothBrake            smoothBrake(
                    cgeo=cgeo, fn_max=fn_max,
    mu=mu,
    useHeatPort=true)
    annotation (Placement(transformation(extent={{-10,-20},{-30,0}})));
  Modelica.Blocks.Sources.Step f_normalized(
    height=1,
    offset=0,
    startTime=0.1)
    annotation (Placement(transformation(extent={{10,10},{-10,30}})));
  Modelica.Mechanics.Rotational.Components.Inertia inertiaLoad(
    J=JL,
    phi(fixed=true, start=0),
    w(fixed=true, start=w0))
    annotation (Placement(transformation(extent={{0,-20},{20,0}})));
  Modelica.Thermal.HeatTransfer.Sensors.HeatFlowSensor heatFlowSensor
    annotation (Placement(transformation(
        extent={{10,-10},{-10,10}},
        rotation=90,
        origin={-60,-50})));
  Modelica.Blocks.Continuous.Integrator integrator
    annotation (Placement(transformation(extent={{-40,-60},{-20,-40}})));
  Modelica.Thermal.HeatTransfer.Components.HeatCapacitor heatCapacitor(
    C=Ctherm, T(fixed=true, start=293.15))
    annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=180,
        origin={-60,-80})));
  Modelica.Mechanics.Rotational.Sensors.SpeedSensor speedSensor annotation (
      Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={0,-30})));
equation
  connect(heatFlowSensor.port_b, heatCapacitor.port)
    annotation (Line(points={{-60,-60},{-60,-70}}, color={191,0,0}));
  connect(heatFlowSensor.Q_flow, integrator.u)
    annotation (Line(points={{-49,-50},{-42,-50}}, color={0,0,127}));
  connect(inertiaLoad.flange_a, speedSensor.flange)
    annotation (Line(points={{0,-10},{0,-20}}, color={0,0,0}));
  connect(f_normalized.y, smoothBrake.f_normalized)
    annotation (Line(points={{-11,20},{-20,20},{-20,1}}, color={0,0,127}));
  connect(smoothBrake.heatPort, heatFlowSensor.port_a) annotation (Line(points={
          {-10,-20},{-10,-30},{-60,-30},{-60,-40}}, color={191,0,0}));
  connect(smoothBrake.flange_a, inertiaLoad.flange_a)
    annotation (Line(points={{-10,-10},{0,-10}}, color={0,0,0}));
  annotation (experiment(
      StopTime=5,
      Interval=0.01,
      Tolerance=1e-06));
end TestBrake;
