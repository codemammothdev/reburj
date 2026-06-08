import 'dart:ui';

import '../engine/level.dart';
import '../engine/movement.dart';

class RampUpFunSeventeen extends Level {
  RampUpFunSeventeen()
      : super(600.0, 700.0, const Offset(65.0, 575.0), const Offset(55.0, 315.0)) {
    addBrick(40.0, 700.0, 20.0, 350.0);
    addBrick(50.0, 120.0, 65.0, 460.0);
    addBrick(50.0, 700.0, 575.0, 350.0);
    addBrick(90.0, 260.0, 505.0, 130.0);
    addBrick(50.0, 30.0, 65.0, 285.0);
    addBrick(290.0, 20.0, 235.0, 410.0, BrickKind.deadly);
    addBrick(20.0, 220.0, 260.0, 590.0, BrickKind.deadly);
    addBrick(280.0, 30.0, 410.0, 685.0);
    addBrick(20.0, 80.0, 390.0, 440.0, BrickKind.deadly);
    addBrick(40.0, 50.0, 390.0, 645.0);
    addBrick(110.0, 30.0, 455.0, 495.0);
    addBrick(20.0, 50.0, 390.0, 505.0);
    addBrick(90.0, 20.0, 505.0, 270.0, BrickKind.deadly);
    addBrick(30.0, 20.0, 425.0, 660.0);
    addBrick(60.0, 120.0, 520.0, 610.0);
    addBrick(20.0, 30.0, 360.0, 655.0);
    addBrick(10.0, 40.0, 45.0, 675.0);
    addBrick(10.0, 160.0, 455.0, 80.0);
    addBrick(20.0, 40.0, 50.0, 250.0);
    addMovingBrick(60.0, 20.0, 170.0, 510.0,
        MovementDescriptor(0.0, -60.0, legDuration: 2.5, ease: Ease.sineInOut));
    addMovingBrick(60.0, 60.0, 170.0, 255.0,
        MovementDescriptor(0.0, 80.0, legDuration: 2.0, ease: Ease.sineInOut));
    addMovingBrick(60.0, 60.0, 255.0, 335.0,
        MovementDescriptor(0.0, -80.0, legDuration: 2.0, ease: Ease.sineInOut));
    addMovingBrick(60.0, 60.0, 340.0, 255.0,
        MovementDescriptor(0.0, 80.0, legDuration: 2.0, ease: Ease.sineInOut));
    addCannon(260.0, 440.0, 0.0, 90.0, 2.0);
    final movingCannon = addCannon(530.0, 500.0, 180.0);
    addMoveAction(movingCannon,
        MovementDescriptor(0.0, -190.0, legDuration: 2.0, ease: Ease.sineInOut));
  }

  @override
  String get name => 'BLOCK SHOT';
}

class GumTwo extends Level {
  GumTwo()
      : super(900.0, 640.0, const Offset(100.0, 345.0), const Offset(770.0, 485.0)) {
    addBrick(80.0, 640.0, 40.0, 320.0);
    addBrick(80.0, 40.0, 120.0, 280.0);
    addBrick(20.0, 440.0, 420.0, 220.0);
    addBrick(20.0, 110.0, 420.0, 555.0);
    addBrick(20.0, 10.0, 420.0, 495.0, BrickKind.deadly);
    addBrick(20.0, 10.0, 420.0, 445.0, BrickKind.deadly);
    addBrick(50.0, 640.0, 875.0, 320.0);
    addBrick(20.0, 150.0, 750.0, 445.0);
    addBrick(120.0, 90.0, 790.0, 565.0);
    addBrick(770.0, 30.0, 465.0, 625.0);
    addBrick(90.0, 20.0, 500.0, 400.0);
    addBrick(100.0, 20.0, 540.0, 380.0);
    addBrick(30.0, 370.0, 540.0, 185.0);
    addBrick(40.0, 20.0, 780.0, 465.0);
    addBrick(20.0, 60.0, 720.0, 580.0);
    addBrick(20.0, 30.0, 700.0, 595.0);
    addBrick(20.0, 30.0, 440.0, 595.0);
    addBrick(10.0, 20.0, 435.0, 570.0);
    addBrick(50.0, 10.0, 475.0, 605.0);
    addBrick(30.0, 10.0, 395.0, 605.0);
    addBrick(10.0, 30.0, 405.0, 585.0);
    addBrick(20.0, 50.0, 90.0, 585.0);
    addBrick(10.0, 30.0, 85.0, 545.0);
    addBrick(30.0, 10.0, 115.0, 605.0);
    addBrick(40.0, 20.0, 780.0, 380.0);
    addBrick(10.0, 50.0, 520.0, 345.0);
    addBrick(10.0, 10.0, 485.0, 385.0);
    addBrick(10.0, 70.0, 560.0, 335.0);
    addBrick(20.0, 90.0, 280.0, 565.0);
    addBrick(20.0, 40.0, 260.0, 590.0);
    addBrick(10.0, 20.0, 265.0, 560.0);
    addMovingBrick(70.0, 20.0, 345.0, 475.0,
        MovementDescriptor(0.0, -120.0, legDuration: 2.5, ease: Ease.sineInOut));
    addMovingBrick(60.0, 20.0, 665.0, 380.0,
        MovementDescriptor(0.0, -150.0, legDuration: 2.5, ease: Ease.sineInOut));
    addMovingBrick(50.0, 20.0, 805.0, 185.0,
        MovementDescriptor(0.0, 150.0, legDuration: 2.5, ease: Ease.sineInOut));
    addCannon(150.0, 325.0, 0.0, 90.0, 1.5);
    addCannon(780.0, 405.0, 0.0, 90.0, 1.5);
  }

  @override
  String get name => 'ACROSS THE CANYON';
}

class GumThree extends Level {
  GumThree()
      : super(640.0, 740.0, const Offset(175.0, 300.0), const Offset(475.0, 610.0)) {
    addBrick(130.0, 740.0, 65.0, 370.0);
    addBrick(150.0, 740.0, 565.0, 370.0);
    addBrick(360.0, 220.0, 310.0, 110.0);
    addBrick(360.0, 50.0, 310.0, 715.0);
    addBrick(130.0, 80.0, 195.0, 360.0);
    addBrick(110.0, 100.0, 435.0, 270.0);
    addBrick(160.0, 40.0, 210.0, 240.0);
    addBrick(90.0, 20.0, 335.0, 230.0, BrickKind.deadly);
    addBrick(120.0, 80.0, 430.0, 425.0);
    addBrick(40.0, 170.0, 150.0, 485.0);
    addBrick(80.0, 60.0, 210.0, 540.0);
    addBrick(90.0, 50.0, 445.0, 570.0);
    addBrick(90.0, 120.0, 175.0, 630.0);
    addBrick(20.0, 80.0, 390.0, 610.0);
    addBrick(20.0, 20.0, 180.0, 500.0);
    addBrick(10.0, 20.0, 175.0, 480.0);
    addBrick(20.0, 20.0, 480.0, 535.0);
    addBrick(10.0, 20.0, 485.0, 515.0);
    addBrick(20.0, 20.0, 480.0, 375.0);
    addBrick(10.0, 10.0, 485.0, 360.0);
    addBrick(20.0, 20.0, 140.0, 310.0);
    addBrick(30.0, 30.0, 235.0, 675.0);
    addBrick(20.0, 20.0, 230.0, 650.0);
    addBrick(40.0, 10.0, 270.0, 685.0);
    addBrick(20.0, 20.0, 210.0, 310.0);
    addCannon(275.0, 275.0, 0.0, 90.0, 1.5);
    addCannon(390.0, 340.0, 180.0, 90.0, 1.5);
    addCannon(250.0, 420.0, 0.0, 90.0, 1.5);
    addCannon(380.0, 485.0, 180.0, 90.0, 1.5);
    addCannon(240.0, 585.0, 0.0, 90.0, 1.5);
  }

  @override
  String get name => 'CATCH';
}

class GumFour extends Level {
  GumFour()
      : super(640.0, 740.0, const Offset(75.0, 290.0), const Offset(570.0, 530.0)) {
    addBrick(60.0, 740.0, 30.0, 370.0);
    addBrick(60.0, 740.0, 610.0, 370.0);
    addBrick(70.0, 270.0, 95.0, 135.0);
    addBrick(30.0, 400.0, 235.0, 200.0);
    addBrick(520.0, 60.0, 320.0, 710.0);
    addBrick(210.0, 120.0, 325.0, 510.0);
    addBrick(160.0, 290.0, 330.0, 145.0);
    addBrick(60.0, 80.0, 330.0, 410.0);
    addBrick(60.0, 400.0, 440.0, 200.0);
    addBrick(50.0, 30.0, 275.0, 305.0);
    addBrick(50.0, 30.0, 385.0, 305.0);
    addBrick(60.0, 20.0, 330.0, 300.0, BrickKind.deadly);
    addBrick(270.0, 20.0, 325.0, 580.0);
    addBrick(330.0, 20.0, 325.0, 600.0);
    addBrick(400.0, 20.0, 320.0, 620.0);
    addBrick(440.0, 20.0, 320.0, 640.0);
    addBrick(470.0, 30.0, 325.0, 665.0);
    addBrick(40.0, 520.0, 560.0, 260.0);
    addCannon(110.0, 285.0, 0.0, 90.0, 1.5);
    addCannon(275.0, 335.0, 0.0, 90.0, 1.5);
    addCannon(385.0, 335.0, 180.0, 90.0, 1.5);
    addCannon(460.0, 415.0, 0.0, 90.0, 1.5);
  }

  @override
  String get name => 'TUNNELING';
}

class GumFive extends Level {
  GumFive()
      : super(600.0, 740.0, const Offset(130.0, 325.0), const Offset(275.0, 245.0)) {
    addBrick(20.0, 240.0, 100.0, 390.0);
    addBrick(110.0, 20.0, 145.0, 260.0);
    addBrick(20.0, 210.0, 210.0, 315.0);
    addBrick(120.0, 20.0, 280.0, 380.0);
    addBrick(20.0, 130.0, 200.0, 595.0);
    addBrick(240.0, 20.0, 310.0, 670.0);
    addBrick(20.0, 30.0, 290.0, 405.0);
    addBrick(120.0, 20.0, 150.0, 520.0);
    addBrick(20.0, 220.0, 350.0, 480.0);
    addBrick(70.0, 20.0, 245.0, 540.0);
    addBrick(110.0, 20.0, 305.0, 600.0);
    addBrick(100.0, 20.0, 270.0, 220.0);
    addBrick(20.0, 70.0, 440.0, 645.0);
    addBrick(80.0, 20.0, 470.0, 600.0);
    addBrick(20.0, 330.0, 500.0, 425.0);
    addBrick(190.0, 20.0, 415.0, 250.0);
    addBrick(40.0, 20.0, 380.0, 525.0);
    addBrick(50.0, 20.0, 465.0, 450.0);
    addBrick(30.0, 20.0, 375.0, 380.0);
    addBrick(20.0, 20.0, 390.0, 545.0);
    addBrick(20.0, 20.0, 450.0, 470.0);
    addBrick(20.0, 50.0, 400.0, 395.0);
    addBrick(20.0, 70.0, 310.0, 265.0);
    addBrick(170.0, 20.0, 405.0, 270.0, BrickKind.deadly);
    addBrick(30.0, 10.0, 375.0, 395.0, BrickKind.deadly);
    addBrick(30.0, 10.0, 475.0, 465.0, BrickKind.deadly);
    addBrick(20.0, 10.0, 370.0, 540.0, BrickKind.deadly);
    addBrick(30.0, 140.0, 235.0, 300.0);
    addBrick(10.0, 30.0, 255.0, 355.0);
    addBrick(20.0, 10.0, 270.0, 365.0);
    addBrick(10.0, 50.0, 185.0, 555.0);
    addBrick(40.0, 10.0, 160.0, 535.0);
    addBrick(10.0, 30.0, 455.0, 625.0);
    addBrick(20.0, 10.0, 470.0, 615.0);
    addBrick(40.0, 10.0, 320.0, 395.0, BrickKind.deadly);
    addCannon(175.0, 315.0, 180.0, 90.0, 1.5);
    addCannon(290.0, 465.0, 0.0, 90.0, 1.5);
    addMovingBrick(50.0, 20.0, 385.0, 310.0,
        MovementDescriptor(60.0, 0.0, legDuration: 1.5, ease: Ease.sineInOut));
  }

  @override
  String get name => 'DOWNTRODDEN';
}

class GumSix extends Level {
  GumSix()
      : super(640.0, 740.0, const Offset(95.0, 495.0), const Offset(275.0, 615.0)) {
    addBrick(20.0, 230.0, 65.0, 400.0);
    addBrick(130.0, 20.0, 120.0, 525.0);
    addBrick(80.0, 20.0, 115.0, 455.0);
    addBrick(20.0, 200.0, 195.0, 485.0);
    addBrick(170.0, 20.0, 140.0, 275.0);
    addBrick(150.0, 20.0, 150.0, 295.0, BrickKind.deadly);
    addBrick(20.0, 40.0, 235.0, 285.0);
    addBrick(110.0, 20.0, 280.0, 315.0);
    addBrick(20.0, 160.0, 285.0, 405.0);
    addBrick(190.0, 20.0, 280.0, 595.0);
    addBrick(60.0, 20.0, 365.0, 475.0);
    addBrick(20.0, 120.0, 385.0, 545.0);
    addBrick(20.0, 40.0, 325.0, 285.0);
    addBrick(170.0, 20.0, 420.0, 275.0);
    addBrick(80.0, 70.0, 545.0, 300.0);
    addBrick(20.0, 340.0, 575.0, 505.0);
    addBrick(280.0, 20.0, 405.0, 705.0);
    addBrick(20.0, 60.0, 245.0, 635.0);
    addBrick(50.0, 20.0, 260.0, 675.0);
    addBrick(20.0, 10.0, 275.0, 690.0);
    addBrick(150.0, 20.0, 410.0, 295.0, BrickKind.deadly);
    addBrick(20.0, 70.0, 495.0, 320.0);
    addBrick(60.0, 20.0, 555.0, 685.0);
    addBrick(20.0, 20.0, 365.0, 685.0);
    addMovingBrick(40.0, 20.0, 175.0, 325.0,
        MovementDescriptor(-55.0, 0.0, legDuration: 2.0, ease: Ease.sineInOut));
    addMovingBrick(40.0, 20.0, 440.0, 550.0,
        MovementDescriptor(80.0, 0.0, legDuration: 2.0, ease: Ease.sineInOut));
    addMovingBrick(40.0, 20.0, 440.0, 345.0,
        MovementDescriptor(-50.0, 0.0, legDuration: 2.0, ease: Ease.sineInOut));
    addCannon(245.0, 350.0, 0.0, 90.0, 1.5);
    addCannon(545.0, 400.0, 180.0, 90.0, 1.5);
  }

  @override
  String get name => 'UPTRODDEN';
}

class RampUpFunThree extends Level {
  RampUpFunThree()
      : super(720.0, 600.0, const Offset(105.0, 320.0), const Offset(630.0, 470.0)) {
    addBrick(80.0, 600.0, 680.0, 300.0);
    addBrick(80.0, 600.0, 40.0, 300.0);
    addBrick(560.0, 250.0, 360.0, 125.0);
    addBrick(70.0, 20.0, 175.0, 260.0);
    addBrick(150.0, 40.0, 325.0, 270.0);
    addBrick(100.0, 80.0, 450.0, 290.0);
    addBrick(20.0, 40.0, 260.0, 310.0);
    addBrick(30.0, 240.0, 95.0, 480.0);
    addBrick(90.0, 190.0, 155.0, 505.0);
    addBrick(80.0, 160.0, 240.0, 520.0);
    addBrick(120.0, 140.0, 340.0, 530.0);
    addBrick(100.0, 170.0, 450.0, 515.0);
    addBrick(140.0, 80.0, 570.0, 560.0);
    addBrick(130.0, 30.0, 335.0, 305.0, BrickKind.deadly);
    addBrick(100.0, 10.0, 450.0, 335.0, BrickKind.deadly);
    addBrick(100.0, 10.0, 450.0, 425.0, BrickKind.deadly);
    addBrick(20.0, 110.0, 510.0, 305.0);
    addBrick(20.0, 110.0, 510.0, 465.0);
    addBrick(120.0, 30.0, 580.0, 265.0, BrickKind.deadly);
    addBrick(40.0, 20.0, 540.0, 335.0);
    addBrick(40.0, 20.0, 620.0, 375.0);
    addBrick(40.0, 20.0, 540.0, 420.0);
    addBrick(40.0, 20.0, 620.0, 450.0);
    addBrick(40.0, 20.0, 620.0, 305.0);
    addBrick(100.0, 10.0, 590.0, 515.0, BrickKind.deadly);
    addBrick(40.0, 30.0, 130.0, 395.0);
    addBrick(30.0, 20.0, 265.0, 430.0);
    addBrick(30.0, 10.0, 165.0, 405.0);
    addBrick(20.0, 40.0, 200.0, 290.0);
    addBrick(40.0, 30.0, 230.0, 265.0, BrickKind.deadly);
    addBrick(20.0, 20.0, 90.0, 350.0);
    addBrick(20.0, 40.0, 530.0, 500.0);
    addMovingBrick(30.0, 20.0, 315.0, 350.0,
        MovementDescriptor(0.0, 80.0, legDuration: 1.5, ease: Ease.sineInOut));
    addMovingBrick(30.0, 20.0, 365.0, 425.0,
        MovementDescriptor(0.0, -80.0, legDuration: 1.5, ease: Ease.sineInOut));
    addMovingBrick(30.0, 20.0, 420.0, 365.0,
        MovementDescriptor(0.0, 30.0, legDuration: 1.5, ease: Ease.sineInOut));
    addMovingBrick(30.0, 20.0, 470.0, 395.0,
        MovementDescriptor(0.0, -30.0, legDuration: 1.5, ease: Ease.sineInOut));
    addVerticalJumper(230.0, 270.0, 1.0, 1.0);
  }

  @override
  String get name => 'SQUEEZE';
}

class RampUpFunFour extends Level {
  RampUpFunFour()
      : super(720.0, 600.0, const Offset(100.0, 390.0), const Offset(555.0, 410.0)) {
    addBrick(70.0, 600.0, 685.0, 300.0);
    addBrick(80.0, 600.0, 40.0, 300.0);
    addBrick(570.0, 230.0, 365.0, 115.0);
    addBrick(570.0, 130.0, 365.0, 535.0);
    addBrick(50.0, 90.0, 105.0, 275.0);
    addBrick(20.0, 130.0, 220.0, 405.0);
    addBrick(20.0, 170.0, 310.0, 315.0);
    addBrick(130.0, 90.0, 475.0, 425.0);
    addBrick(130.0, 60.0, 475.0, 260.0);
    addBrick(110.0, 90.0, 595.0, 275.0);
    addBrick(40.0, 20.0, 560.0, 390.0);
    addBrick(50.0, 60.0, 105.0, 440.0);
    addBrick(80.0, 10.0, 170.0, 465.0, BrickKind.deadly);
    addBrick(80.0, 10.0, 170.0, 235.0, BrickKind.deadly);
    addBrick(180.0, 10.0, 320.0, 465.0, BrickKind.deadly);
    addBrick(90.0, 10.0, 365.0, 235.0, BrickKind.deadly);
    addBrick(170.0, 10.0, 495.0, 375.0, BrickKind.deadly);
    addBrick(40.0, 20.0, 630.0, 330.0);
    addBrick(70.0, 20.0, 575.0, 460.0);
    addBrick(130.0, 10.0, 475.0, 295.0, BrickKind.deadly);
    addBrick(20.0, 40.0, 220.0, 250.0);
    addBrick(70.0, 10.0, 265.0, 235.0, BrickKind.deadly);
    addMovingBrick(40.0, 20.0, 170.0, 265.0,
        MovementDescriptor(0.0, 170.0, legDuration: 2.5, ease: Ease.sineInOut));
    addMovingBrick(30.0, 20.0, 265.0, 435.0,
        MovementDescriptor(0.0, -170.0, legDuration: 2.5, ease: Ease.sineInOut));
    addMovingBrick(30.0, 20.0, 355.0, 265.0,
        MovementDescriptor(0.0, 170.0, legDuration: 2.5, ease: Ease.sineInOut));
    addMovingBrick(40.0, 20.0, 410.0, 325.0,
        MovementDescriptor(90.0, 0.0, legDuration: 2.5, ease: Ease.sineInOut));
  }

  @override
  String get name => 'PACKED ELEVATORS';
}

class RampUpFunSix extends Level {
  RampUpFunSix()
      : super(600.0, 720.0, const Offset(220.0, 635.0), const Offset(415.0, 305.0)) {
    addBrick(170.0, 720.0, 515.0, 360.0);
    addBrick(110.0, 720.0, 55.0, 360.0);
    addBrick(260.0, 240.0, 300.0, 120.0);
    addBrick(260.0, 70.0, 300.0, 685.0);
    addBrick(100.0, 30.0, 220.0, 575.0);
    addBrick(140.0, 40.0, 360.0, 375.0);
    addBrick(20.0, 70.0, 280.0, 555.0, BrickKind.deadly);
    addBrick(20.0, 100.0, 350.0, 600.0, BrickKind.deadly);
    addBrick(20.0, 90.0, 350.0, 440.0, BrickKind.deadly);
    addBrick(70.0, 80.0, 395.0, 610.0);
    addBrick(70.0, 70.0, 395.0, 430.0);
    addBrick(20.0, 30.0, 420.0, 555.0);
    addBrick(20.0, 30.0, 180.0, 635.0);
    addBrick(20.0, 140.0, 280.0, 395.0, BrickKind.deadly);
    addBrick(60.0, 310.0, 140.0, 565.0);
    addBrick(60.0, 300.0, 140.0, 150.0);
    addBrick(20.0, 180.0, 180.0, 470.0, BrickKind.deadly);
    addBrick(20.0, 90.0, 180.0, 285.0, BrickKind.deadly);
    addBrick(20.0, 40.0, 280.0, 260.0, BrickKind.deadly);
    addBrick(50.0, 20.0, 315.0, 405.0, BrickKind.deadly);
    addBrick(80.0, 20.0, 230.0, 250.0, BrickKind.deadly);
    addBrick(100.0, 20.0, 340.0, 250.0);
    addBrick(40.0, 50.0, 410.0, 265.0);
    addBrick(20.0, 30.0, 300.0, 340.0);
    addBrick(40.0, 20.0, 130.0, 400.0);
    addMovingBrick(30.0, 20.0, 315.0, 440.0,
        MovementDescriptor(0.0, 140.0, legDuration: 3.0, ease: Ease.sineInOut));
    addMovingBrick(60.0, 20.0, 230.0, 535.0,
        MovementDescriptor(0.0, -255.0, legDuration: 3.0, ease: Ease.sineInOut));
  }

  @override
  String get name => 'DOUBLY DOOMED';
}

class RampUpBumEight extends Level {
  RampUpBumEight()
      : super(600.0, 800.0, const Offset(125.0, 285.0), const Offset(125.0, 410.0)) {
    addBrick(600.0, 230.0, 300.0, 115.0);
    addBrick(110.0, 570.0, 55.0, 515.0);
    addBrick(110.0, 570.0, 545.0, 515.0);
    addBrick(380.0, 80.0, 300.0, 760.0);
    addBrick(150.0, 70.0, 185.0, 360.0);
    addBrick(20.0, 30.0, 250.0, 410.0);
    addBrick(30.0, 20.0, 275.0, 355.0, BrickKind.deadly);
    addBrick(80.0, 30.0, 300.0, 380.0, BrickKind.deadly);
    addBrick(110.0, 30.0, 315.0, 410.0, BrickKind.deadly);
    addBrick(40.0, 50.0, 280.0, 450.0, BrickKind.deadly);
    addBrick(30.0, 20.0, 315.0, 435.0, BrickKind.deadly);
    addBrick(20.0, 40.0, 290.0, 495.0, BrickKind.deadly);
    addBrick(20.0, 30.0, 270.0, 490.0, BrickKind.deadly);
    addBrick(20.0, 70.0, 290.0, 550.0);
    addBrick(70.0, 40.0, 315.0, 605.0, BrickKind.deadly);
    addBrick(30.0, 30.0, 365.0, 610.0, BrickKind.deadly);
    addBrick(40.0, 20.0, 340.0, 635.0, BrickKind.deadly);
    addBrick(30.0, 30.0, 305.0, 640.0, BrickKind.deadly);
    addBrick(10.0, 10.0, 375.0, 415.0, BrickKind.deadly);
    addBrick(80.0, 40.0, 430.0, 250.0, BrickKind.deadly);
    addBrick(50.0, 20.0, 365.0, 240.0, BrickKind.deadly);
    addBrick(30.0, 10.0, 325.0, 235.0, BrickKind.deadly);
    addBrick(20.0, 10.0, 365.0, 255.0, BrickKind.deadly);
    addBrick(30.0, 20.0, 455.0, 280.0, BrickKind.deadly);
    addBrick(20.0, 110.0, 480.0, 325.0, BrickKind.deadly);
    addBrick(10.0, 40.0, 485.0, 400.0, BrickKind.deadly);
    addBrick(50.0, 10.0, 465.0, 715.0, BrickKind.deadly);
    addBrick(30.0, 10.0, 475.0, 705.0, BrickKind.deadly);
    addBrick(10.0, 30.0, 485.0, 685.0, BrickKind.deadly);
    addBrick(10.0, 10.0, 475.0, 695.0, BrickKind.deadly);
    addBrick(50.0, 60.0, 135.0, 520.0);
    addBrick(20.0, 40.0, 120.0, 700.0);
    addBrick(40.0, 20.0, 150.0, 710.0);
    addBrick(30.0, 40.0, 175.0, 530.0);
    addBrick(20.0, 50.0, 120.0, 575.0, BrickKind.deadly);
    addBrick(60.0, 10.0, 160.0, 555.0, BrickKind.deadly);
    addBrick(20.0, 20.0, 140.0, 570.0, BrickKind.deadly);
    addBrick(10.0, 10.0, 115.0, 605.0, BrickKind.deadly);
    addBrick(20.0, 20.0, 180.0, 710.0, BrickKind.deadly);
    addBrick(40.0, 10.0, 210.0, 715.0, BrickKind.deadly);
    addBrick(10.0, 30.0, 255.0, 470.0, BrickKind.deadly);
    addBrick(20.0, 20.0, 120.0, 480.0);
    addBrick(30.0, 20.0, 125.0, 315.0);
    addBrick(30.0, 10.0, 155.0, 320.0);
    addBrick(20.0, 40.0, 480.0, 250.0);
    addWingsPowerup(160.0, 240.0);
  }

  @override
  String get name => 'TIRELESS';
}

class RampUpFunEight extends Level {
  RampUpFunEight()
      : super(660.0, 720.0, const Offset(90.0, 605.0), const Offset(580.0, 365.0)) {
    addBrick(70.0, 720.0, 625.0, 360.0);
    addBrick(70.0, 720.0, 35.0, 360.0);
    addBrick(40.0, 240.0, 205.0, 600.0);
    addBrick(40.0, 520.0, 395.0, 260.0);
    addBrick(40.0, 20.0, 570.0, 345.0);
    addBrick(60.0, 20.0, 100.0, 540.0);
    addBrick(90.0, 20.0, 180.0, 470.0);
    addBrick(200.0, 20.0, 435.0, 530.0);
    addBrick(80.0, 20.0, 550.0, 435.0);
    addBrick(20.0, 20.0, 385.0, 550.0, BrickKind.deadly);
    addThwomp(490.0, 560.0, 1.0, 1.0);
    addBrick(10.0, 90.0, 230.0, 655.0);
    addBrick(10.0, 70.0, 585.0, 685.0);
    addBrick(10.0, 70.0, 585.0, 300.0);
    addMovingBrick(50.0, 20.0, 190.0, 385.0,
        MovementDescriptor(-80.0, 0.0, legDuration: 2.5, ease: Ease.sineInOut));
    addMovingBrick(50.0, 20.0, 285.0, 385.0,
        MovementDescriptor(0.0, 145.0, legDuration: 2.5, ease: Ease.sineInOut));
    addMovingBrick(40.0, 20.0, 460.0, 435.0,
        MovementDescriptor(0.0, -145.0, legDuration: 2.5, ease: Ease.sineInOut));
  }

  @override
  String get name => 'ARTFUL DASHING';
}

class RampUpFunTen extends Level {
  RampUpFunTen()
      : super(680.0, 680.0, const Offset(75.0, 425.0), const Offset(75.0, 480.0)) {
    addBrick(60.0, 680.0, 30.0, 340.0);
    addBrick(60.0, 680.0, 650.0, 340.0);
    addBrick(490.0, 20.0, 305.0, 460.0);
    addBrick(50.0, 390.0, 85.0, 195.0);
    addBrick(80.0, 160.0, 580.0, 600.0);
    addBrick(60.0, 340.0, 230.0, 170.0);
    addBrick(20.0, 30.0, 300.0, 435.0, BrickKind.deadly);
    addBrick(20.0, 360.0, 300.0, 180.0, BrickKind.deadly);
    addBrick(110.0, 370.0, 390.0, 185.0);
    addBrick(20.0, 30.0, 480.0, 435.0, BrickKind.deadly);
    addBrick(20.0, 350.0, 480.0, 175.0, BrickKind.deadly);
    addBrick(20.0, 20.0, 385.0, 480.0, BrickKind.deadly);
    addBrick(20.0, 140.0, 385.0, 610.0, BrickKind.deadly);
    addBrick(20.0, 50.0, 205.0, 495.0, BrickKind.deadly);
    addBrick(20.0, 110.0, 205.0, 625.0, BrickKind.deadly);
    addBrick(40.0, 50.0, 260.0, 495.0);
    addBrick(30.0, 30.0, 295.0, 485.0);
    addBrick(40.0, 30.0, 480.0, 485.0);
    addBrick(10.0, 180.0, 615.0, 140.0);
    addBrick(10.0, 290.0, 265.0, 145.0);
    addBrick(10.0, 100.0, 65.0, 615.0);
    addBrick(10.0, 110.0, 535.0, 625.0);
    addBrick(10.0, 70.0, 525.0, 645.0);
    addBrick(20.0, 30.0, 510.0, 665.0);
    addBrick(30.0, 20.0, 165.0, 480.0);
    addBrick(10.0, 20.0, 115.0, 350.0);
    addBrick(20.0, 30.0, 120.0, 375.0);
    addMovingBrick(70.0, 20.0, 565.0, 420.0,
        MovementDescriptor(0.0, -150.0, legDuration: 2.5, ease: Ease.sineInOut));
  }

  @override
  String get name => 'HOOP HOP';
}

class RampUpFunSixteen extends Level {
  RampUpFunSixteen()
      : super(600.0, 680.0, const Offset(60.0, 345.0), const Offset(245.0, 520.0)) {
    addBrick(40.0, 680.0, 20.0, 340.0);
    addBrick(80.0, 280.0, 80.0, 140.0);
    addBrick(30.0, 370.0, 225.0, 185.0);
    addBrick(30.0, 100.0, 225.0, 460.0);
    addBrick(40.0, 260.0, 380.0, 130.0);
    addBrick(110.0, 680.0, 545.0, 340.0);
    addBrick(40.0, 20.0, 420.0, 350.0);
    addBrick(100.0, 30.0, 290.0, 445.0);
    addBrick(50.0, 20.0, 465.0, 410.0);
    addBrick(120.0, 20.0, 300.0, 470.0);
    addBrick(80.0, 30.0, 280.0, 495.0);
    addBrick(30.0, 170.0, 215.0, 595.0);
    addBrick(260.0, 80.0, 360.0, 640.0);
    addBrick(150.0, 30.0, 415.0, 585.0);
    addBrick(100.0, 30.0, 440.0, 555.0);
    addBrick(60.0, 30.0, 460.0, 525.0);
    addBrick(20.0, 90.0, 480.0, 465.0);
    addBrick(40.0, 60.0, 380.0, 330.0);
    addBrick(40.0, 20.0, 340.0, 390.0);
    addBrick(40.0, 20.0, 360.0, 370.0);
    addBrick(20.0, 30.0, 330.0, 415.0);
    addBrick(40.0, 10.0, 410.0, 535.0, BrickKind.deadly);
    addBrick(40.0, 10.0, 340.0, 485.0, BrickKind.deadly);
    addBrick(10.0, 100.0, 195.0, 610.0);
    addBrick(10.0, 150.0, 45.0, 545.0);
    addBrick(10.0, 140.0, 125.0, 70.0);
    addBrick(20.0, 20.0, 240.0, 590.0);
    addBrick(20.0, 20.0, 460.0, 500.0);
    addCannon(235.0, 390.0, 0.0, -90.0, 2.0);
    addCannon(435.0, 280.0, 0.0, 90.0, 2.0);
    addCannon(455.0, 435.0, 180.0, 90.0, 2.0);
    addMovingBrick(40.0, 20.0, 165.0, 360.0,
        MovementDescriptor(0.0, -90.0, legDuration: 2.0, ease: Ease.sineInOut));
  }

  @override
  String get name => 'AIMING WELL';
}

class RampUpFunNineteen extends Level {
  RampUpFunNineteen()
      : super(700.0, 700.0, const Offset(65.0, 355.0), const Offset(495.0, 610.0)) {
    addBrick(40.0, 700.0, 20.0, 350.0);
    addBrick(40.0, 700.0, 680.0, 350.0);
    addBrick(90.0, 290.0, 85.0, 145.0);
    addBrick(20.0, 130.0, 140.0, 225.0);
    addBrick(20.0, 80.0, 160.0, 250.0);
    addBrick(620.0, 40.0, 350.0, 680.0);
    addBrick(20.0, 440.0, 255.0, 220.0, BrickKind.deadly);
    addBrick(20.0, 130.0, 255.0, 595.0, BrickKind.deadly);
    addBrick(60.0, 330.0, 340.0, 165.0);
    addBrick(20.0, 100.0, 425.0, 610.0, BrickKind.deadly);
    addBrick(20.0, 480.0, 425.0, 240.0, BrickKind.deadly);
    addBrick(60.0, 370.0, 520.0, 185.0);
    addBrick(20.0, 70.0, 470.0, 625.0);
    addBrick(70.0, 20.0, 515.0, 590.0);
    addBrick(10.0, 60.0, 455.0, 630.0);
    addBrick(50.0, 20.0, 505.0, 650.0);
    addBrick(20.0, 10.0, 540.0, 655.0);
    addBrick(10.0, 30.0, 445.0, 645.0);
    addBrick(80.0, 20.0, 80.0, 650.0);
    addBrick(20.0, 50.0, 50.0, 615.0);
    addBrick(20.0, 20.0, 70.0, 630.0);
    addBrick(50.0, 10.0, 635.0, 655.0);
    addBrick(20.0, 30.0, 650.0, 635.0);
    addBrick(10.0, 20.0, 635.0, 640.0);
    addBrick(10.0, 100.0, 45.0, 540.0);
    addBrick(10.0, 160.0, 485.0, 185.0);
    addCannon(160.0, 310.0, 0.0, 90.0, 2.0);
    addCannon(360.0, 350.0, 0.0, 90.0, 2.0);
    addMovingBrick(50.0, 20.0, 605.0, 360.0,
        MovementDescriptor(0.0, 210.0, legDuration: 3.0, ease: Ease.sineInOut));
  }

  @override
  String get name => 'THE TRIALS OF HOOPS';
}

class RampUpFunTwenty extends Level {
  RampUpFunTwenty()
      : super(700.0, 800.0, const Offset(80.0, 370.0), const Offset(95.0, 480.0)) {
    addBrick(60.0, 800.0, 30.0, 400.0, BrickKind.deadly);
    addBrick(60.0, 800.0, 670.0, 400.0, BrickKind.deadly);
    addBrick(110.0, 30.0, 115.0, 430.0, BrickKind.deadly);
    addBrick(230.0, 40.0, 285.0, 450.0, BrickKind.deadly);
    addBrick(30.0, 50.0, 415.0, 440.0, BrickKind.deadly);
    addBrick(50.0, 90.0, 425.0, 510.0, BrickKind.deadly);
    addBrick(580.0, 80.0, 350.0, 760.0, BrickKind.deadly);
    addBrick(580.0, 240.0, 350.0, 120.0, BrickKind.deadly);
    addBrick(70.0, 20.0, 95.0, 280.0);
    addBrick(110.0, 30.0, 115.0, 255.0, BrickKind.deadly);
    addBrick(70.0, 60.0, 205.0, 270.0, BrickKind.deadly);
    addBrick(110.0, 20.0, 115.0, 455.0);
    addBrick(20.0, 100.0, 70.0, 515.0);
    addBrick(20.0, 20.0, 160.0, 475.0);
    addBrick(70.0, 20.0, 455.0, 565.0, BrickKind.deadly);
    addBrick(30.0, 90.0, 285.0, 675.0, BrickKind.deadly);
    addBrick(30.0, 50.0, 245.0, 495.0, BrickKind.deadly);
    addBrick(20.0, 50.0, 220.0, 525.0, BrickKind.deadly);
    addBrick(40.0, 50.0, 80.0, 695.0, BrickKind.deadly);
    addBrick(60.0, 30.0, 130.0, 705.0, BrickKind.deadly);
    addBrick(20.0, 50.0, 70.0, 645.0, BrickKind.deadly);
    addBrick(60.0, 60.0, 330.0, 690.0, BrickKind.deadly);
    addBrick(30.0, 30.0, 375.0, 705.0, BrickKind.deadly);
    addBrick(70.0, 10.0, 425.0, 715.0, BrickKind.deadly);
    addBrick(20.0, 40.0, 630.0, 700.0, BrickKind.deadly);
    addBrick(50.0, 30.0, 615.0, 530.0, BrickKind.deadly);
    addBrick(30.0, 40.0, 625.0, 495.0, BrickKind.deadly);
    addBrick(40.0, 40.0, 620.0, 260.0, BrickKind.deadly);
    addBrick(30.0, 30.0, 625.0, 295.0, BrickKind.deadly);
    addBrick(20.0, 30.0, 630.0, 325.0, BrickKind.deadly);
    addBrick(40.0, 20.0, 580.0, 250.0, BrickKind.deadly);
    addBrick(20.0, 40.0, 230.0, 410.0, BrickKind.deadly);
    addBrick(30.0, 30.0, 430.0, 400.0, BrickKind.deadly);
    addBrick(20.0, 20.0, 455.0, 410.0, BrickKind.deadly);
    addBrick(80.0, 30.0, 280.0, 255.0, BrickKind.deadly);
    addBrick(20.0, 20.0, 330.0, 250.0, BrickKind.deadly);
    addBrick(30.0, 10.0, 255.0, 275.0, BrickKind.deadly);
    addBrick(10.0, 20.0, 165.0, 280.0, BrickKind.deadly);
    addBrick(20.0, 10.0, 70.0, 410.0, BrickKind.deadly);
    addBrick(10.0, 20.0, 215.0, 420.0, BrickKind.deadly);
    addBrick(10.0, 40.0, 175.0, 410.0, BrickKind.deadly);
    addBrick(20.0, 10.0, 400.0, 245.0, BrickKind.deadly);
    addBrick(20.0, 10.0, 475.0, 415.0, BrickKind.deadly);
    addBrick(30.0, 20.0, 275.0, 420.0, BrickKind.deadly);
    addBrick(10.0, 10.0, 245.0, 425.0, BrickKind.deadly);
    addBrick(10.0, 50.0, 635.0, 365.0, BrickKind.deadly);
    addBrick(10.0, 40.0, 455.0, 535.0, BrickKind.deadly);
    addBrick(20.0, 10.0, 490.0, 580.0, BrickKind.deadly);
    addBrick(30.0, 10.0, 590.0, 550.0, BrickKind.deadly);
    addBrick(10.0, 20.0, 605.0, 505.0, BrickKind.deadly);
    addBrick(10.0, 30.0, 635.0, 460.0, BrickKind.deadly);
    addBrick(10.0, 40.0, 635.0, 660.0, BrickKind.deadly);
    addBrick(50.0, 10.0, 595.0, 715.0, BrickKind.deadly);
    addBrick(10.0, 10.0, 395.0, 705.0, BrickKind.deadly);
    addBrick(20.0, 20.0, 310.0, 650.0, BrickKind.deadly);
    addBrick(10.0, 10.0, 325.0, 655.0, BrickKind.deadly);
    addBrick(20.0, 30.0, 260.0, 705.0, BrickKind.deadly);
    addBrick(10.0, 10.0, 275.0, 625.0, BrickKind.deadly);
    addBrick(10.0, 10.0, 205.0, 545.0, BrickKind.deadly);
    addBrick(20.0, 30.0, 270.0, 485.0, BrickKind.deadly);
    addBrick(10.0, 10.0, 285.0, 475.0, BrickKind.deadly);
    addBrick(20.0, 20.0, 390.0, 480.0, BrickKind.deadly);
    addBrick(10.0, 20.0, 395.0, 500.0, BrickKind.deadly);
    addBrick(30.0, 10.0, 175.0, 715.0, BrickKind.deadly);
    addBrick(20.0, 10.0, 110.0, 685.0, BrickKind.deadly);
    addBrick(10.0, 50.0, 65.0, 595.0, BrickKind.deadly);
    addBrick(20.0, 30.0, 235.0, 315.0, BrickKind.deadly);
    addBrick(30.0, 10.0, 260.0, 330.0, BrickKind.deadly);
    addBrick(10.0, 10.0, 280.0, 335.0, BrickKind.deadly);
    addBrick(10.0, 10.0, 250.0, 320.0, BrickKind.deadly);
    addBrick(10.0, 10.0, 220.0, 305.0, BrickKind.deadly);
    addBrick(20.0, 10.0, 300.0, 425.0, BrickKind.deadly);
    addBrick(10.0, 10.0, 225.0, 495.0, BrickKind.deadly);
    addBrick(10.0, 20.0, 290.0, 345.0, BrickKind.deadly);
    addBrick(10.0, 80.0, 410.0, 355.0, BrickKind.deadly);
    addBrick(10.0, 30.0, 420.0, 370.0, BrickKind.deadly);
    addBrick(10.0, 30.0, 400.0, 355.0, BrickKind.deadly);
    addBrick(10.0, 30.0, 420.0, 315.0, BrickKind.deadly);
    addCannon(120.0, 310.0, 0.0, 90.0, 2.0);
    addCannon(305.0, 385.0, 0.0, -90.0, 2.0);
    addCannon(410.0, 270.0, 0.0, 90.0, 2.0);
    addCannon(560.0, 380.0, 90.0, 180.0, 2.0);
    addCannon(550.0, 645.0, 180.0, -90.0, 2.0);
    addCannon(375.0, 585.0, 180.0, 90.0, 2.0);
    addCannon(220.0, 600.0, 180.0, -90.0, 2.0);
    addCannon(495.0, 515.0, 90.0, 0.0, 2.0);
  }

  @override
  String get name => 'MEASURED';
}

class RampUpFunTwentyOne extends Level {
  RampUpFunTwentyOne()
      : super(700.0, 800.0, const Offset(335.0, 275.0), const Offset(215.0, 650.0)) {
    addBrick(60.0, 800.0, 30.0, 400.0, BrickKind.deadly);
    addBrick(60.0, 800.0, 670.0, 400.0, BrickKind.deadly);
    addBrick(80.0, 20.0, 240.0, 630.0);
    addBrick(20.0, 100.0, 190.0, 670.0);
    addBrick(20.0, 40.0, 290.0, 640.0);
    addBrick(580.0, 40.0, 350.0, 780.0, BrickKind.deadly);
    addBrick(200.0, 20.0, 520.0, 540.0);
    addBrick(20.0, 180.0, 630.0, 620.0);
    addBrick(100.0, 20.0, 370.0, 210.0);
    addBrick(20.0, 40.0, 410.0, 550.0);
    addBrick(20.0, 100.0, 550.0, 645.0);
    addBrick(130.0, 20.0, 475.0, 685.0);
    addBrick(20.0, 20.0, 570.0, 605.0);
    addBrick(20.0, 20.0, 610.0, 645.0);
    addBrick(110.0, 20.0, 355.0, 670.0, BrickKind.deadly);
    addBrick(20.0, 10.0, 420.0, 670.0, BrickKind.deadly);
    addBrick(10.0, 30.0, 305.0, 645.0, BrickKind.deadly);
    addBrick(80.0, 10.0, 220.0, 615.0, BrickKind.deadly);
    addBrick(40.0, 10.0, 200.0, 605.0, BrickKind.deadly);
    addBrick(160.0, 40.0, 140.0, 740.0, BrickKind.deadly);
    addBrick(120.0, 720.0, 120.0, 360.0, BrickKind.deadly);
    addBrick(120.0, 530.0, 580.0, 265.0, BrickKind.deadly);
    addBrick(340.0, 200.0, 350.0, 100.0, BrickKind.deadly);
    addBrick(80.0, 240.0, 220.0, 320.0, BrickKind.deadly);
    addBrick(110.0, 40.0, 235.0, 460.0, BrickKind.deadly);
    addBrick(20.0, 40.0, 190.0, 500.0, BrickKind.deadly);
    addBrick(10.0, 30.0, 185.0, 585.0, BrickKind.deadly);
    addBrick(10.0, 20.0, 185.0, 530.0, BrickKind.deadly);
    addBrick(40.0, 10.0, 220.0, 485.0, BrickKind.deadly);
    addBrick(10.0, 20.0, 295.0, 465.0, BrickKind.deadly);
    addBrick(30.0, 10.0, 315.0, 470.0, BrickKind.deadly);
    addBrick(10.0, 20.0, 265.0, 430.0, BrickKind.deadly);
    addBrick(50.0, 10.0, 340.0, 480.0, BrickKind.deadly);
    addBrick(30.0, 30.0, 275.0, 385.0, BrickKind.deadly);
    addBrick(70.0, 10.0, 325.0, 390.0, BrickKind.deadly);
    addBrick(30.0, 20.0, 275.0, 330.0, BrickKind.deadly);
    addBrick(20.0, 10.0, 300.0, 325.0, BrickKind.deadly);
    addBrick(20.0, 50.0, 270.0, 295.0, BrickKind.deadly);
    addBrick(10.0, 20.0, 265.0, 360.0, BrickKind.deadly);
    addBrick(10.0, 20.0, 265.0, 260.0, BrickKind.deadly);
    addBrick(20.0, 30.0, 270.0, 215.0, BrickKind.deadly);
    addBrick(20.0, 10.0, 290.0, 205.0, BrickKind.deadly);
    addBrick(10.0, 20.0, 315.0, 210.0, BrickKind.deadly);
    addBrick(40.0, 10.0, 440.0, 205.0, BrickKind.deadly);
    addBrick(20.0, 90.0, 510.0, 245.0, BrickKind.deadly);
    addBrick(10.0, 30.0, 495.0, 215.0, BrickKind.deadly);
    addBrick(10.0, 10.0, 475.0, 280.0, BrickKind.deadly);
    addBrick(20.0, 20.0, 490.0, 275.0, BrickKind.deadly);
    addBrick(30.0, 20.0, 505.0, 350.0, BrickKind.deadly);
    addBrick(20.0, 10.0, 480.0, 355.0, BrickKind.deadly);
    addBrick(10.0, 30.0, 515.0, 305.0, BrickKind.deadly);
    addBrick(40.0, 30.0, 500.0, 430.0, BrickKind.deadly);
    addBrick(60.0, 10.0, 430.0, 430.0, BrickKind.deadly);
    addBrick(20.0, 20.0, 470.0, 430.0, BrickKind.deadly);
    addBrick(10.0, 10.0, 515.0, 450.0, BrickKind.deadly);
    addBrick(10.0, 10.0, 515.0, 395.0, BrickKind.deadly);
    addBrick(60.0, 20.0, 310.0, 310.0, BrickKind.deadly);
    addBrick(80.0, 10.0, 380.0, 310.0, BrickKind.deadly);
    addBrick(100.0, 10.0, 470.0, 365.0, BrickKind.deadly);
    addBrick(30.0, 10.0, 305.0, 380.0, BrickKind.deadly);
    addBrick(20.0, 20.0, 510.0, 380.0, BrickKind.deadly);
    addBrick(30.0, 20.0, 505.0, 520.0, BrickKind.deadly);
    addBrick(10.0, 20.0, 515.0, 500.0, BrickKind.deadly);
    addBrick(40.0, 20.0, 240.0, 750.0, BrickKind.deadly);
    addBrick(50.0, 10.0, 285.0, 755.0, BrickKind.deadly);
    addBrick(30.0, 20.0, 625.0, 750.0, BrickKind.deadly);
    addBrick(30.0, 10.0, 595.0, 755.0, BrickKind.deadly);
    addBrick(10.0, 20.0, 635.0, 730.0, BrickKind.deadly);
    addBrick(40.0, 20.0, 530.0, 560.0);
    addBrick(20.0, 20.0, 610.0, 560.0);
    addBrick(20.0, 20.0, 490.0, 705.0);
    addBrick(10.0, 10.0, 295.0, 665.0, BrickKind.deadly);
    addBrick(10.0, 10.0, 205.0, 715.0, BrickKind.deadly);
    addBrick(10.0, 10.0, 225.0, 735.0, BrickKind.deadly);
    addCannon(460.0, 325.0, 180.0, 90.0, 2.0);
    addCannon(345.0, 350.0, 0.0, 90.0, 2.0);
    addCannon(435.0, 400.0, 180.0, 90.0, 2.0);
    addCannon(325.0, 425.0, 0.0, 90.0, 2.0);
    addCannon(430.0, 485.0, 180.0, 90.0, 2.0);
    addCannon(270.0, 550.0, 0.0, 90.0, 2.0);
    addCannon(410.0, 245.0, 90.0, 0.0, 2.0);
    addCannon(350.0, 720.0, 135.0, -135.0, 2.0);
  }

  @override
  String get name => 'UNFORTUNATE';
}

class RampUpFunTwentyFour extends Level {
  RampUpFunTwentyFour()
      : super(600.0, 820.0, const Offset(90.0, 300.0), const Offset(500.0, 625.0)) {
    addBrick(60.0, 820.0, 30.0, 410.0);
    addBrick(60.0, 820.0, 570.0, 410.0);
    addBrick(480.0, 210.0, 300.0, 105.0);
    addBrick(190.0, 20.0, 155.0, 370.0);
    addBrick(140.0, 80.0, 280.0, 250.0);
    addBrick(20.0, 30.0, 220.0, 345.0);
    addBrick(20.0, 170.0, 340.0, 375.0);
    addBrick(20.0, 130.0, 240.0, 445.0);
    addBrick(240.0, 20.0, 350.0, 520.0);
    addMovingBrick(40.0, 20.0, 390.0, 450.0,
        MovementDescriptor(70.0, 0.0, legDuration: 2.0, ease: Ease.sineInOut));
    addBrick(140.0, 170.0, 420.0, 295.0, BrickKind.deadly);
    addBrick(50.0, 190.0, 515.0, 305.0);
    addBrick(50.0, 10.0, 515.0, 405.0, BrickKind.deadly);
    addBrick(50.0, 20.0, 85.0, 350.0);
    addBrick(10.0, 30.0, 65.0, 325.0);
    addBrick(30.0, 20.0, 195.0, 350.0);
    addBrick(70.0, 10.0, 145.0, 355.0, BrickKind.deadly);
    addBrick(10.0, 30.0, 255.0, 425.0, BrickKind.deadly);
    addBrick(80.0, 30.0, 500.0, 600.0);
    addBrick(30.0, 70.0, 445.0, 620.0);
    addBrick(220.0, 30.0, 350.0, 670.0);
    addBrick(50.0, 60.0, 360.0, 560.0);
    addBrick(50.0, 70.0, 265.0, 620.0);
    addBrick(100.0, 40.0, 190.0, 605.0);
    addBrick(150.0, 80.0, 135.0, 780.0);
    addBrick(130.0, 60.0, 125.0, 710.0);
    addBrick(10.0, 30.0, 325.0, 305.0, BrickKind.deadly);
    addBrick(40.0, 160.0, 160.0, 505.0);
    addBrick(30.0, 50.0, 125.0, 450.0);
    addBrick(30.0, 50.0, 75.0, 560.0);
    addBrick(30.0, 30.0, 125.0, 630.0);
    addBrick(20.0, 20.0, 150.0, 635.0);
    addBrick(10.0, 20.0, 105.0, 435.0, BrickKind.deadly);
    addBrick(10.0, 20.0, 95.0, 545.0, BrickKind.deadly);
    addBrick(20.0, 80.0, 200.0, 700.0);
    addBrick(140.0, 10.0, 410.0, 745.0, BrickKind.deadly);
    addBrick(40.0, 10.0, 320.0, 690.0, BrickKind.deadly);
    addBrick(10.0, 60.0, 535.0, 720.0, BrickKind.deadly);
    addBrick(20.0, 30.0, 530.0, 630.0);
    addBrick(20.0, 20.0, 470.0, 625.0);
    addBrick(30.0, 10.0, 360.0, 595.0, BrickKind.deadly);
    addBrick(10.0, 30.0, 185.0, 500.0, BrickKind.deadly);
    addGun(220.0, 790.0, -90.0, 524.0, 3.5, 0.5);
    addBrick(20.0, 20.0, 220.0, 810.0);
    addBrick(310.0, 70.0, 385.0, 785.0);
    addWingsPowerup(120.0, 225.0);
    addVerticalJumper(460.0, 370.0, 1.0, 0.5, 120.0);
  }

  @override
  String get name => 'BAD DUNGEON';
}

class RampUpFunTwentySix extends Level {
  RampUpFunTwentySix()
      : super(600.0, 640.0, const Offset(365.0, 270.0), const Offset(495.0, 515.0)) {
    addBrick(30.0, 90.0, 335.0, 245.0);
    addBrick(110.0, 30.0, 405.0, 215.0);
    addBrick(30.0, 180.0, 445.0, 320.0);
    addBrick(100.0, 30.0, 335.0, 305.0);
    addBrick(290.0, 30.0, 395.0, 425.0);
    addBrick(30.0, 80.0, 165.0, 300.0);
    addBrick(30.0, 180.0, 235.0, 350.0);
    addBrick(30.0, 50.0, 300.0, 345.0);
    addBrick(240.0, 30.0, 230.0, 185.0);
    addBrick(30.0, 110.0, 95.0, 225.0);
    addBrick(70.0, 30.0, 115.0, 295.0);
    addBrick(40.0, 10.0, 130.0, 275.0, BrickKind.deadly);
    addBrick(10.0, 40.0, 425.0, 390.0, BrickKind.deadly);
    addBrick(10.0, 30.0, 315.0, 275.0, BrickKind.deadly);
    addBrick(40.0, 10.0, 200.0, 205.0, BrickKind.deadly);
    addBrick(100.0, 30.0, 130.0, 355.0);
    addBrick(30.0, 170.0, 95.0, 455.0);
    addBrick(240.0, 30.0, 200.0, 555.0);
    addBrick(40.0, 40.0, 165.0, 475.0, BrickKind.deadly);
    addBrick(30.0, 30.0, 260.0, 455.0);
    addBrick(30.0, 130.0, 525.0, 505.0);
    addBrick(250.0, 30.0, 415.0, 585.0);
    addBrick(20.0, 10.0, 165.0, 450.0, BrickKind.deadly);
    addBrick(20.0, 10.0, 165.0, 500.0, BrickKind.deadly);
    addBrick(70.0, 60.0, 475.0, 470.0);
    addBrick(30.0, 10.0, 335.0, 565.0, BrickKind.deadly);
    addBrick(30.0, 50.0, 425.0, 465.0, BrickKind.deadly);
    addBrick(30.0, 80.0, 395.0, 480.0);
    addBrick(20.0, 40.0, 370.0, 460.0);
    addBrick(20.0, 20.0, 350.0, 450.0);
    addWingsPowerup(390.0, 245.0);
    addVerticalJumper(425.0, 480.0, 1.0, 3.0, 75.0);
  }

  @override
  String get name => 'BETTER CAGES';
}
