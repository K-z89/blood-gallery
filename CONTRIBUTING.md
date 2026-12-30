# 🤝 Contributing to blood-gallery

Thanks for helping make the little blood drop a better artist! 🩸🎨

## Getting started

1. Install the Blood compiler: `pip install git+https://github.com/K-z89/bloodc`
2. Build the app: `./build.sh`
3. Run the tests: `bloodc src/main.blood --test`
4. Try the demo: `./blood-gallery demo examples`

## Guidelines

- All application code is written in **Blood** (`.blood` files in `src/`).
- Keep OS interaction inside `src/platform.blood` — see `PORTING.md`.
- New filters go in `src/filters.blood` and should be wired into
  `apply_filter` plus the `filters` command listing.
- Add a `test` block next to new code when it makes sense.
- Small, focused pull requests are easier to review and merge. ✨
