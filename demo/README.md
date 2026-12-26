# Indexed PNG replay

[Commitkin](https://www.commitkin.com) runs the original scikit-image test against two [Pillow builds](https://github.com/commitkin/demo-pillow). This independent historical demonstration uses the [pre-fix source](https://github.com/scikit-image/scikit-image/tree/3f61816d6b81e6ab642a4793c7b43c1f02b676e0) and the original test file, conftests and 116-byte PNG.

The workflow prepares a CPython 3.12 Linux x86-64 image with pinned wheels and four shared Meson extensions. The standalone requirements file pins Pillow 13.0.0 for discovery. Each offline test installs the wheel from the corresponding producer revision in its place. The checkout is marked as a virtual project so the test reads the plugin directly from source.

```sh
python -m pytest tests/skimage2/io/test_pil.py::test_imread_index_png_with_alpha
```

Only this test runs. A skipped test does not count as a pass.
