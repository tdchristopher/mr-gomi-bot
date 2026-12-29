# Perception Architecture

```text
            OBJECT
         ┌────┴────┐
     TCS34725   VL53L5CX (8×8 ToF)
      R/G/B/C     d(x,y)
         └────┬────┘
            ESP32
   ┌──────────┴──────────┐
 color classifier   geometry pipeline
 RED/GREEN/BLUE/?   width · height · d(x) · d'(x) · d''(x) · w(y)
                         ↓
               CAN / NOT CAN / UNKNOWN
                         ↓
                 RGB + white LED · data log
```

Color and can-identity are separate problems — **color never decides whether something is a can.** The can classifier uses required conditions (width ∧ height ∧ cylinder), and returns **UNKNOWN** rather than guessing when a measurement isn't reliable.

**MVP target:** ≥70% CAN / NOT-CAN accuracy on a balanced acceptance set of objects never used for tuning (UNKNOWN counts as wrong).

See the [current requirements](PRD_v2.md) and [hardware bill of materials](../hardware/BOM.md).
