within CCC_test.EvaporativeCooler.archived_20261218;
block DryHxCalculation
  "Calculates the primary and secondary outlet air temperatures of a dry air-to-air heat exchanger from the inlet temperatures, the volume flow rates and the effectiveness"

  Buildings.Controls.OBC.CDL.Interfaces.RealInput TDryBulPriIn(
    final unit="K",
    displayUnit="degC",
    final quantity="ThermodynamicTemperature")
    "Dry bulb temperature of the primary inlet air"
    annotation (Placement(transformation(origin={-140,100}, extent={{-20,-20},{20,20}}),
      iconTransformation(origin={-140,100}, extent={{-20,-20},{20,20}})));

  Buildings.Controls.OBC.CDL.Interfaces.RealInput TDryBulSecIn(
    final unit="K",
    displayUnit="degC",
    final quantity="ThermodynamicTemperature")
    "Dry bulb temperature of the secondary inlet air"
    annotation (Placement(transformation(origin={-140,20}, extent={{-20,-20},{20,20}}),
      iconTransformation(origin={-140,20}, extent={{-20,-20},{20,20}})));

  Buildings.Controls.OBC.CDL.Interfaces.RealInput VPri_flow(
    final unit="m3/s",
    final quantity="VolumeFlowRate")
    "Primary air volume flow rate"
    annotation (Placement(transformation(origin={-140,-60}, extent={{-20,-20},{20,20}}),
      iconTransformation(origin={-140,-60}, extent={{-20,-20},{20,20}})));

  Buildings.Controls.OBC.CDL.Interfaces.RealInput VSec_flow(
    final unit="m3/s",
    final quantity="VolumeFlowRate")
    "Secondary air volume flow rate"
    annotation (Placement(transformation(origin={-140,-100}, extent={{-20,-20},{20,20}}),
      iconTransformation(origin={-140,-100}, extent={{-20,-20},{20,20}})));

  Buildings.Controls.OBC.CDL.Interfaces.RealInput eff(
    final min=0,
    final max=1,
    final unit="1")
    "Heat exchanger effectiveness"
    annotation (Placement(transformation(origin={-140,60}, extent={{-20,-20},{20,20}}),
      iconTransformation(origin={-140,60}, extent={{-20,-20},{20,20}})));

  Buildings.Controls.OBC.CDL.Interfaces.RealOutput TDryBulPriOut(
    displayUnit="degC",
    final unit="K",
    final quantity="ThermodynamicTemperature")
    "Dry bulb temperature of the primary outlet air"
    annotation (Placement(transformation(origin={140,60}, extent={{-20,-20},{20,20}}),
      iconTransformation(origin={140,60}, extent={{-20,-20},{20,20}})));

  Buildings.Controls.OBC.CDL.Interfaces.RealOutput TDryBulSecOut(
    displayUnit="degC",
    final unit="K",
    final quantity="ThermodynamicTemperature")
    "Dry bulb temperature of the secondary outlet air"
    annotation (Placement(transformation(origin={140,-60}, extent={{-20,-20},{20,20}}),
      iconTransformation(origin={140,-60}, extent={{-20,-20},{20,20}})));

protected
  constant Modelica.Units.SI.Density rhoAir=Buildings.Media.Air.dStp
    "Assumed air density used to convert volume flow to mass flow";
  constant Modelica.Units.SI.SpecificHeatCapacity cpAir=
    Buildings.Utilities.Psychrometrics.Constants.cpAir
    "Specific heat capacity of dry air";
  Modelica.Units.SI.ThermalConductance CPri
    "Heat capacity rate of the primary air";
  Modelica.Units.SI.ThermalConductance CSec
    "Heat capacity rate of the secondary air";
  Modelica.Units.SI.ThermalConductance CMin
    "Smaller of the two heat capacity rates";
  Modelica.Units.SI.ThermalConductance CHot
    "Heat capacity rate of the stream with the higher inlet temperature";
  Modelica.Units.SI.ThermalConductance CCold
    "Heat capacity rate of the stream with the lower inlet temperature";
  Modelica.Units.SI.Temperature THotIn
    "Higher of the two inlet air temperatures";
  Modelica.Units.SI.Temperature TColdIn
    "Lower of the two inlet air temperatures";
  Modelica.Units.SI.Temperature THotOut
    "Outlet temperature of the stream with the higher inlet temperature";
  Modelica.Units.SI.Temperature TColdOut
    "Outlet temperature of the stream with the lower inlet temperature";
  Modelica.Units.SI.HeatFlowRate Q_flow
    "Heat transfer rate from the hotter to the colder air stream";
equation
  CPri = rhoAir*abs(VPri_flow)*cpAir;
  CSec = rhoAir*abs(VSec_flow)*cpAir;
  CMin = min(CPri, CSec);

  // Sort the two streams by their inlet temperatures so the model is valid
  // whether the primary air is hotter or colder than the secondary air.
  THotIn = max(TDryBulPriIn, TDryBulSecIn);
  TColdIn = min(TDryBulPriIn, TDryBulSecIn);
  CHot = if TDryBulPriIn >= TDryBulSecIn then CPri else CSec;
  CCold = if TDryBulPriIn >= TDryBulSecIn then CSec else CPri;

  // Effectiveness equations. Heat transfer is zero if either stream has
  // negligible flow or if the two inlet temperatures are equal, which avoids
  // division by zero in the outlet temperature calculations below.
  if abs(VPri_flow) <= 0.001 or abs(VSec_flow) <= 0.001
     or (THotIn - TColdIn) <= 0 then
    Q_flow = 0;
    THotOut = THotIn;
    TColdOut = TColdIn;
  else
    Q_flow = eff*CMin*(THotIn - TColdIn);
    THotOut = THotIn - Q_flow/CHot;
    TColdOut = TColdIn + Q_flow/CCold;
  end if;

  // Map the hot and cold stream outlet temperatures back to the primary and
  // secondary outlet air temperatures.
  TDryBulPriOut = if TDryBulPriIn >= TDryBulSecIn then THotOut else TColdOut;
  TDryBulSecOut = if TDryBulPriIn >= TDryBulSecIn then TColdOut else THotOut;
annotation (defaultComponentName="dryHxCal",
  Documentation(info="<html>
<p>
Block that calculates the primary and secondary outlet air dry-bulb temperatures
of a dry air-to-air heat exchanger from the inlet air dry-bulb temperatures, the
air volume flow rates and the heat exchanger effectiveness.
</p>
<h4>Heat exchanger effectiveness equations</h4>
<p>
The heat capacity rates of the primary and secondary air streams are
</p>
<p align=\"center\" style=\"font-style:italic;\">
C<sub>Pri</sub> = &rho;<sub>air</sub> |V&#775;<sub>Pri</sub>| c<sub>p,air</sub><br/>
C<sub>Sec</sub> = &rho;<sub>air</sub> |V&#775;<sub>Sec</sub>| c<sub>p,air</sub>
</p>
<p>
where &rho;<sub>air</sub> = <code>Buildings.Media.Air.dStp</code> is the air density
at standard conditions and c<sub>p,air</sub> is the dry-air specific heat capacity.
The heat transfer rate is calculated from the effectiveness definition
</p>
<p align=\"center\" style=\"font-style:italic;\">
Q&#775; = eff C<sub>min</sub> (T<sub>hot,in</sub> - T<sub>cold,in</sub>)
</p>
<p>
where <code>CMin = min(CPri, CSec)</code> is the smaller heat capacity rate,
and <code>THotIn</code> and <code>TColdIn</code> are the higher and lower of the
two inlet air temperatures. The outlet temperatures of the hotter and colder streams are
</p>
<p align=\"center\" style=\"font-style:italic;\">
T<sub>hot,out</sub> = T<sub>hot,in</sub> - Q&#775;/C<sub>hot</sub><br/>
T<sub>cold,out</sub> = T<sub>cold,in</sub> + Q&#775;/C<sub>cold</sub>
</p>
<p>
where <code>CHot</code> and <code>CCold</code> are the heat capacity rates of the
hotter and colder streams, respectively. Whether the primary side or the secondary side
is <code>C_min</code>, and whether the primary air is hotter or colder than the secondary
air, are determined internally from the inputs. When the primary air is the
<code>C_min</code> stream, the primary temperature change equals
<code>eff (T<sub>hot,in</sub> - T<sub>cold,in</sub>)</code>, and the secondary
temperature change is proportionally smaller, and vice versa. The two inlet temperatures
are internally sorted, so the model is valid whether the primary air is hotter or colder
than the secondary air.
</p>
<p>
If either volume flow rate has a magnitude of at most 0.001 m<sup>3</sup>/s, or if the
two inlet temperatures are equal, the heat transfer rate is set to zero, which avoids
division by zero, and both outlet temperatures equal their respective inlet temperatures.
</p>
</html>", revisions="<html>
<ul>
<li>
December 21, 2026 by Cline:<br/>
First implementation.
</li>
</ul>
</html>"), Icon(coordinateSystem(extent={{-120,-120},{120,120}}),
                graphics={
  Rectangle(extent={{-120,120},{120,-120}},
      lineColor={0,0,0},
    fillColor={255,255,255},
    fillPattern=FillPattern.Solid),
  Text(extent={{-150,160},{150,120}},
    textString="%name",
    textColor={0,0,255}),
  Line(
    points={{-96,94},{-60,90},{-20,70},{20,26}},
    color={0,0,0},
    smooth=Smooth.Bezier),
  Line(
    points={{-100,100},{-100,20}},
    color={0,0,0},
    smooth=Smooth.Bezier),
  Line(
    points={{-100,20},{40,20}},
    color={0,0,0},
    smooth=Smooth.Bezier),
  Text(extent={{38,70},{118,50}},
    textColor={0,0,127},
    textString="TDryBulPriOut"),
  Text(extent={{38,-50},{118,-70}},
    textColor={0,0,127},
    textString="TDryBulSecOut")}),
    Diagram(coordinateSystem(extent={{-120,-120},{120,120}})));
end DryHxCalculation;
