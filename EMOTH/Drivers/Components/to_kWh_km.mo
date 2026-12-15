within EMOTH.Drivers.Components;
function to_kWh_km
  "Convert from joule/meter to kilo watt hour / kilometer"
  extends Modelica.Units.Icons.Conversion;
  input LinearEnergyConsumption J_per_m "Value in J/m";
  output EnergyConsumption_kWh_km kWh_per_km "Value in kWh/km";
algorithm
  kWh_per_km := J_per_m/3600;
  annotation (Inline=true,Icon(coordinateSystem(preserveAspectRatio=true, extent={{-100,
            -100},{100,100}}), graphics={Text(
          extent={{-20,100},{-100,54}},
          textString="J/m",
          textColor={0,0,0}),Text(
          extent={{100,-50},{-10,-100}},
          textString="kWh/km",
          textColor={0,0,0})}));
end to_kWh_km;
