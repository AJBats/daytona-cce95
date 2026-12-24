/* torque_curves: CCE's 002E01B4-002E0223, data
 * Which torque curve a car has, 14 cars with automatic and 14 with manual gears. */
    .balign 4
    .global torque_curves_automatic
torque_curves_automatic:
    .4byte torque_curve_1
    .4byte torque_curve_1
    .4byte torque_curve_2
    .4byte torque_curve_5
    .4byte torque_curve_4
    .4byte torque_curve_11
    .4byte torque_curve_2
    .4byte torque_curve_3
    .4byte torque_curve_5
    .4byte torque_curve_1
    .4byte torque_curve_5
    .4byte torque_curve_1
    .4byte torque_curve_1
    .4byte torque_curve_1
    .global torque_curves_manual
torque_curves_manual:
    .4byte torque_curve_6
    .4byte torque_curve_6
    .4byte torque_curve_7
    .4byte torque_curve_10
    .4byte torque_curve_9
    .4byte torque_curve_12
    .4byte torque_curve_7
    .4byte torque_curve_8
    .4byte torque_curve_10
    .4byte torque_curve_6
    .4byte torque_curve_10
    .4byte torque_curve_6
    .4byte torque_curve_6
    .4byte torque_curve_6
