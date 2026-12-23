within CCC_test.EvaporativeCooler.archived_20261218.Validation;
model DryHxCalculation "Validation of the DryHxCalculation block"
  extends Modelica.Icons.Example;

  parameter Modelica.Units.SI.Temperature TPri_nominal=303.15
    "Nominal primary inlet air drybulb temperature";
  parameter Modelica.Units.SI.Temperature TSec_nominal=293.15
    "Nominal secondary inlet air drybulb temperature";
  parameter Modelica.Units.SI.VolumeFlowRate V_flow_nominal=1
    "Nominal air volume flowrate";
  parameter Real eff_nominal(
    unit="1")=0.8
    "Nominal heat exchanger effectiveness";

  CCC_test.EvaporativeCooler.archived_20261218.DryHxCalculation dryHxCal1
    "Primary air is hotter and has the smaller heat capacity rate" annotation (
      Placement(transformation(origin={70,90}, extent={{-10,-10},{10,10}})));

  CCC_test.EvaporativeCooler.archived_20261218.DryHxCalculation dryHxCal2
    "Primary air is hotter and the secondary air has the smaller heat capacity rate"
    annotation (Placement(transformation(origin={70,30}, extent={{-10,-10},{10,
            10}})));

  CCC_test.EvaporativeCooler.archived_20261218.DryHxCalculation dryHxCal3
    "Primary air is colder and has the smaller heat capacity rate" annotation (
      Placement(transformation(origin={70,-30}, extent={{-10,-10},{10,10}})));

  CCC_test.EvaporativeCooler.archived_20261218.DryHxCalculation dryHxCal4
    "Both inlet air temperatures are equal" annotation (Placement(
        transformation(origin={70,-90}, extent={{-10,-10},{10,10}})));

  CCC_test.EvaporativeCooler.archived_20261218.DryHxCalculation dryHxCal5
    "Negligible secondary airflow" annotation (Placement(transformation(origin=
            {70,-150}, extent={{-10,-10},{10,10}})));

protected
  Modelica.Blocks.Sources.Constant TPriCon(k=TPri_nominal)
    "Constant primary inlet drybulb temperature signal"
    annotation (Placement(transformation(origin={-70,80}, extent={{-10,-10},{10,10}})));

  Modelica.Blocks.Sources.Constant TSecCon(k=TSec_nominal)
    "Constant secondary inlet drybulb temperature signal"
    annotation (Placement(transformation(origin={-70,40}, extent={{-10,-10},{10,10}})));

  Modelica.Blocks.Sources.Constant effCon(k=eff_nominal)
    "Constant effectiveness signal"
    annotation (Placement(transformation(origin={-70,0}, extent={{-10,-10},{10,10}})));

  Modelica.Blocks.Sources.Constant V_flowCon(k=V_flow_nominal)
    "Constant volume flowrate signal"
    annotation (Placement(transformation(origin={-70,-40}, extent={{-10,-10},{10,10}})));

  Modelica.Blocks.Sources.Constant VPriHalfCon(k=0.5*V_flow_nominal)
    "Primary volume flowrate giving the primary stream the smaller heat capacity rate"
    annotation (Placement(transformation(origin={-70,-80}, extent={{-10,-10},{10,10}})));

  Modelica.Blocks.Sources.Constant VSecHalfCon(k=0.5*V_flow_nominal)
    "Secondary volume flowrate giving the secondary stream the smaller heat capacity rate"
    annotation (Placement(transformation(origin={-70,-120}, extent={{-10,-10},{10,10}})));

  Modelica.Blocks.Sources.Constant VSecLowCon(final k=0.0005)
    "Secondary-air volume flow rate below the zero-effectiveness threshold"
    annotation (Placement(transformation(origin={-70,-160}, extent={{-10,-10},{10,10}})));

  Modelica.Blocks.Sources.Constant TEquCon(k=300)
    "Equal inlet drybulb temperature signal for both streams"
    annotation (Placement(transformation(origin={-70,120}, extent={{-10,-10},{10,10}})));
equation
  connect(TPriCon.y, dryHxCal1.TDryBulPriIn) annotation (Line(points={{-59,80},
          {54,80},{54,98.3333},{58.3333,98.3333}},
                              color={0,0,127}));
  connect(effCon.y, dryHxCal1.eff) annotation (Line(points={{-59,0},{0,0},{0,16},
          {54,16},{54,95},{58.3333,95}},
          color={0,0,127}));
  connect(TSecCon.y, dryHxCal1.TDryBulSecIn) annotation (Line(points={{-59,40},
          {4,40},{4,91.6667},{58.3333,91.6667}},
                              color={0,0,127}));
  connect(VPriHalfCon.y, dryHxCal1.VPri_flow) annotation (Line(points={{-59,-80},
          {0,-80},{0,-46},{-2,-46},{-2,82},{56,82},{56,85},{58.3333,85}},
                         color={0,0,127}));
  connect(V_flowCon.y, dryHxCal1.VSec_flow) annotation (Line(points={{-59,-40},
          {0,-40},{0,16},{54,16},{54,78},{56,78},{56,81.6667},{58.3333,81.6667}},
                              color={0,0,127}));
  connect(TPriCon.y, dryHxCal2.TDryBulPriIn) annotation (Line(points={{-59,80},
          {52,80},{52,38.3333},{58.3333,38.3333}},
                              color={0,0,127}));
  connect(effCon.y, dryHxCal2.eff) annotation (Line(points={{-59,0},{0,0},{0,16},
          {54,16},{54,35},{58.3333,35}},
          color={0,0,127}));
  connect(TSecCon.y, dryHxCal2.TDryBulSecIn) annotation (Line(points={{-59,40},
          {54,40},{54,31.6667},{58.3333,31.6667}},
                              color={0,0,127}));
  connect(V_flowCon.y, dryHxCal2.VPri_flow) annotation (Line(points={{-59,-40},
          {0,-40},{0,16},{54,16},{54,25},{58.3333,25}},
                        color={0,0,127}));
  connect(VSecHalfCon.y, dryHxCal2.VSec_flow) annotation (Line(points={{-59,
          -120},{88,-120},{88,14},{56,14},{56,21.6667},{58.3333,21.6667}},
                              color={0,0,127}));
  connect(TSecCon.y, dryHxCal3.TDryBulPriIn) annotation (Line(points={{-59,40},
          {40,40},{40,-21.6667},{58.3333,-21.6667}},
                               color={0,0,127}));
  connect(effCon.y, dryHxCal3.eff) annotation (Line(points={{-59,0},{0,0},{0,
          -28},{58.3333,-28},{58.3333,-25}},
          color={0,0,127}));
  connect(TPriCon.y, dryHxCal3.TDryBulSecIn) annotation (Line(points={{-59,80},
          {52,80},{52,-24},{58.3333,-24},{58.3333,-28.3333}},
                               color={0,0,127}));
  connect(VPriHalfCon.y, dryHxCal3.VPri_flow) annotation (Line(points={{-59,-80},
          {0,-80},{0,-46},{-2,-46},{-2,-35},{58.3333,-35}},
                          color={0,0,127}));
  connect(V_flowCon.y, dryHxCal3.VSec_flow) annotation (Line(points={{-59,-40},
          {-2,-40},{-2,-38.3333},{58.3333,-38.3333}},
                               color={0,0,127}));
  connect(TEquCon.y, dryHxCal4.TDryBulPriIn) annotation (Line(points={{-59,120},
          {-48,120},{-48,-81.6667},{58.3333,-81.6667}},
                               color={0,0,127}));
  connect(effCon.y, dryHxCal4.eff) annotation (Line(points={{-59,0},{0,0},{0,
          -28},{54,-28},{54,-85},{58.3333,-85}},
          color={0,0,127}));
  connect(TEquCon.y, dryHxCal4.TDryBulSecIn) annotation (Line(points={{-59,120},
          {-48,120},{-48,-82},{52,-82},{52,-88.3333},{58.3333,-88.3333}},
                               color={0,0,127}));
  connect(V_flowCon.y, dryHxCal4.VPri_flow) annotation (Line(points={{-59,-40},
          {0,-40},{0,-95},{58.3333,-95}},
                          color={0,0,127}));
  connect(V_flowCon.y, dryHxCal4.VSec_flow) annotation (Line(points={{-59,-40},
          {0,-40},{0,-94},{54,-94},{54,-98.3333},{58.3333,-98.3333}},
                               color={0,0,127}));
  connect(TPriCon.y, dryHxCal5.TDryBulPriIn) annotation (Line(points={{-59,80},
          {-59,-25.8335},{58.3333,-25.8335},{58.3333,-141.667}},
                               color={0,0,127}));
  connect(effCon.y, dryHxCal5.eff) annotation (Line(points={{-59,0},{0,0},{0,
          -28},{54,-28},{54,-76},{84,-76},{84,-82},{86,-82},{86,-136},{56,-136},
          {56,-145},{58.3333,-145}},
          color={0,0,127}));
  connect(TSecCon.y, dryHxCal5.TDryBulSecIn) annotation (Line(points={{-59,40},
          {-59,-49.1665},{58.3333,-49.1665},{58.3333,-148.333}},
                               color={0,0,127}));
  connect(V_flowCon.y, dryHxCal5.VPri_flow) annotation (Line(points={{-59,-40},
          {0,-40},{0,-96},{54,-96},{54,-155},{58.3333,-155}},
                           color={0,0,127}));
  connect(VSecLowCon.y, dryHxCal5.VSec_flow) annotation (Line(points={{-59,-160},
          {54,-160},{54,-158.333},{58.3333,-158.333}},
                               color={0,0,127}));
initial equation
  // With rho_air = 1.2 kg/m3, cp_air = 1006 J/(kg K), eff = 0.8, and
  // an inlet temperature difference of 10 K:
  // C_pri(0.5 m3/s) = 603.6 W/K, C_sec(1 m3/s) = 1207.2 W/K,
  // Q = 0.8*603.6*10 = 4828.8 W.
  // Case 1: primary is hot and is C_min: TPriOut = 303.15 - 8 = 295.15 K,
  //                                     TSecOut = 293.15 + 4 = 297.15 K.
  assert(abs(dryHxCal1.TDryBulPriOut - 295.15) < 1e-6,
    "Incorrect primary outlet temperature when the primary stream is hot and has the smaller heat capacity rate.");
  assert(abs(dryHxCal1.TDryBulSecOut - 297.15) < 1e-6,
    "Incorrect secondary outlet temperature when the primary stream is hot and has the smaller heat capacity rate.");
  // Case 2: primary is hot, secondary is C_min: TPriOut = 303.15 - 4 = 299.15 K,
  //                                            TSecOut = 293.15 + 8 = 301.15 K.
  assert(abs(dryHxCal2.TDryBulPriOut - 299.15) < 1e-6,
    "Incorrect primary outlet temperature when the secondary stream has the smaller heat capacity rate.");
  assert(abs(dryHxCal2.TDryBulSecOut - 301.15) < 1e-6,
    "Incorrect secondary outlet temperature when the secondary stream has the smaller heat capacity rate.");
  // Case 3: primary is cold and is C_min: TPriOut = 293.15 + 8 = 301.15 K,
  //                                      TSecOut = 303.15 - 4 = 299.15 K.
  assert(abs(dryHxCal3.TDryBulPriOut - 301.15) < 1e-6,
    "Incorrect primary outlet temperature when the primary stream is cold and has the smaller heat capacity rate.");
  assert(abs(dryHxCal3.TDryBulSecOut - 299.15) < 1e-6,
    "Incorrect secondary outlet temperature when the primary stream is cold and has the smaller heat capacity rate.");
  // Case 4: equal inlet temperatures give unchanged outlet temperatures.
  assert(abs(dryHxCal4.TDryBulPriOut - 300) < 1e-6,
    "The primary outlet temperature must equal the inlet temperature when both inlet temperatures are equal.");
  assert(abs(dryHxCal4.TDryBulSecOut - 300) < 1e-6,
    "The secondary outlet temperature must equal the inlet temperature when both inlet temperatures are equal.");
  // Case 5: negligible secondary airflow gives unchanged outlet temperatures.
  assert(abs(dryHxCal5.TDryBulPriOut - TPri_nominal) < 1e-6,
    "The primary outlet temperature must equal its inlet temperature when secondary airflow is below the threshold.");
  assert(abs(dryHxCal5.TDryBulSecOut - TSec_nominal) < 1e-6,
    "The secondary outlet temperature must equal its inlet temperature when secondary airflow is below the threshold.");
annotation (Documentation(info="<html>
<p>
This model validates
<a href=\"modelica://CCC_test.EvaporativeCooler.archived_20261218.DryHxCalculation\">
Buildings.Fluid.Humidifiers.EvaporativeCoolers.WetCoil.BaseClasses.DryHxCalculation</a>,
which calculates the primary- and secondary-air outlet dry-bulb temperatures of a dry
air-to-air heat exchanger from the inlet air dry-bulb temperatures, the air volume flow
rates and the heat exchanger effectiveness.
</p>
<p>
All instances use an effectiveness of <code>eff=0.8</code>. The air mass flow rates are
derived internally from the volume flow rates using
<code>Buildings.Media.Air.dStp=1.2 kg/m3</code> and the dry-air specific heat capacity
<code>cpAir=1006 J/(kg K)</code>. Hence, a 0.5 m3/s stream has a heat capacity rate of
603.6 W/K and a 1 m3/s stream has a heat capacity rate of 1207.2 W/K.
</p>
<p>
This model considers five validation instances with:
</p>
<ul>
<li>
Instance 1: primary air hotter than secondary air with the primary stream having the
smaller heat capacity rate (<code>VPri_flow=0.5 m3/s</code>, <code>VSec_flow=1 m3/s</code>,
inlet temperatures 303.15 K and 293.15 K). The primary outlet temperature equals
303.15 - 0.8*10 = 295.15 K and the secondary outlet temperature equals
293.15 + 4 = 297.15 K.
</li>
<li>
Instance 2: primary air hotter than secondary air with the secondary stream having the
smaller heat capacity rate (<code>VPri_flow=1 m3/s</code>, <code>VSec_flow=0.5 m3/s</code>).
The primary outlet temperature equals 303.15 - 4 = 299.15 K and the secondary outlet
temperature equals 293.15 + 8 = 301.15 K.
</li>
<li>
Instance 3: primary air colder than secondary air with the primary stream having the
smaller heat capacity rate. The inlet temperatures are swapped relative to instance 1,
and the primary outlet temperature equals 293.15 + 8 = 301.15 K while the secondary
outlet temperature equals 303.15 - 4 = 299.15 K.
</li>
<li>
Instance 4: equal inlet air temperatures of 300 K, giving unchanged outlet temperatures.
</li>
<li>
Instance 5: negligible secondary airflow of <code>VSec_flow=0.0005 m3/s</code>, below
the <code>0.001 m3/s</code> threshold, giving unchanged outlet temperatures.
</li>
</ul>
<p>
Initialization assertions verify the outlet temperatures of all five instances against
these analytic reference values.
</p>
</html>", revisions="<html>
<ul>
<li>
December 21, 2026 by Cline:<br/>
First implementation.
</li>
</ul>
</html>"),
experiment(
    StopTime=1,
    Interval=0.1,
      Tolerance=1e-6),
    Diagram(coordinateSystem(extent={{-100,-180},{100,140}})),
    Icon(coordinateSystem(extent={{-100,-100},{100,100}})));
end DryHxCalculation;
