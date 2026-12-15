within EMOTH.Drivers.Components;
function from_kWh_km
  "Convert from kilo watt hour / kilometer to joule/meter"
  extends Modelica.Units.Icons.Conversion;
  input EnergyConsumption_kWh_km kWh_per_km "Value in kWh/km";
  output LinearEnergyConsumption J_per_m "Value in J/m";
algorithm
  J_per_m := kWh_per_km*3600;
  annotation (Inline=true,Icon(coordinateSystem(preserveAspectRatio=true, extent={{-100,
            -100},{100,100}}), graphics={Text(
          extent={{-20,100},{-100,54}},
          textColor={0,0,0},
          textString="kWh/km"),
                             Text(
          extent={{100,-50},{-10,-100}},
          textColor={0,0,0},
          textString="J/m")}));
end from_kWh_km;
