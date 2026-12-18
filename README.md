# sample-flutter

Install the tools pinned in `.mise.toml`:

```
mise install
```

Run `mise run update 3.50.2` to clean and regenerate both the sample app and
plugin with the specified Flutter version. The version is optional and defaults
to the version configured in `.mise.toml`.

Individual tasks are available as `mise run init`, `mise run app`, and
`mise run plugin`. Running `mise run` executes the default `init` task.
