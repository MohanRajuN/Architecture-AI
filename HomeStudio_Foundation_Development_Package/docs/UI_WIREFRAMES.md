# UI wireframes (functional layout baseline)

## Desktop — project workspace
```text
┌──────────────────────────────────────────────────────────────────────────────┐
│ HomeStudio  Project ▾  Edit ▾  View ▾  Insert ▾  Materials ▾  Export ▾       │
├──────────────┬───────────────────────────────────────────────┬───────────────┤
│ PROJECT      │                                               │ PROPERTIES    │
│ Levels       │                 PLAN / 3D VIEW                │ Selection     │
│  Ground      │                                               │ Position      │
│  First       │     [2D] [3D] [Split] [Orbit] [Walkthrough]    │ Dimensions    │
│ Rooms        │                                               │ Material      │
│ Living       │                                               │ Constraints   │
│ Kitchen      │                                               │               │
│ Bedroom      │                                               │ [Apply]       │
├──────────────┴───────────────────────────────────────────────┴───────────────┤
│ Status: Metric • Snap 10 mm • Autosaved • Offline • Measurement confidence  │
└──────────────────────────────────────────────────────────────────────────────┘
```

## Desktop — inspiration and materials browser
```text
┌──────────────────────────────────────────────────────────────────────────────┐
│ Search materials, furniture, rooms...     Filters ▾   Sort ▾                 │
├────────────────┬───────────────────────────────┬─────────────────────────────┤
│ FILTERS        │ RESULTS                        │ DETAILS                     │
│ Room type      │ [Preview] [Preview] [Preview]  │ Source / licence             │
│ Style          │ [Preview] [Preview] [Preview]  │ Dimensions / PBR maps        │
│ Region         │ [Preview] [Preview] [Preview]  │ Add to project               │
│ Colour         │                               │ Attribution / rights status  │
└────────────────┴───────────────────────────────┴─────────────────────────────┘
```

## Mobile — creation canvas
```text
┌────────────────────────────┐
│ ‹ Project        Undo  ⋯   │
├────────────────────────────┤
│                            │
│       PLAN / 3D CANVAS     │
│    pinch zoom • pan        │
│    tap object to select    │
│                            │
├────────────────────────────┤
│ Select  Draw  Measure  Add │
├────────────────────────────┤
│ Properties                 │
│ Width       [ 3.600 m ]     │
│ Height      [ 2.800 m ]     │
│ Material    [ Choose ]      │
│ [Apply]       [Done]        │
└────────────────────────────┘
```

## Mobile — walkthrough
```text
┌────────────────────────────┐
│ ‹ Living room     Settings │
├────────────────────────────┤
│                            │
│       FULLSCREEN 3D        │
│   drag: look / orbit       │
│   on-screen joystick       │
│   pinch: zoom (orbit mode) │
│                            │
├────────────────────────────┤
│ [◉]          [Walk / Orbit] │
│ [Reset view]     [Exit]     │
└────────────────────────────┘
```

## Interaction and accessibility rules
- Every numeric dimension shows unit and precision; editable values are not silently rounded.
- Show measurement method, confidence/uncertainty, and verified state in the property inspector.
- Desktop supports mouse, keyboard, and optional 3D navigation bindings.
- Mobile supports touch targets sized for fingers, pinch/pan, undo, and contextual property editing.
- Provide keyboard equivalents for every core desktop action; maintain focus order and screen-reader labels.
- Destructive actions require undo or confirmation.
- Display a persistent offline indicator; no sign-in or cloud dependency.
