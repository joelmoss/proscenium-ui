# Proscenium::UI
Short description and motivation.

## Usage
How to use my plugin.

## Installation
Add this line to your application's Gemfile:

```ruby
gem "proscenium-ui"
```

And then execute:
```bash
$ bundle
```

Or install it yourself as:
```bash
$ gem install proscenium-ui
```

### Optional dependencies

The telephone field (`tel_field`) needs two gems that Proscenium::UI does not install for you,
because no other component uses them. If you use it, add both to your Gemfile:

```ruby
gem "phonelib"   # >= 0.10.8, < 1
gem "countries"  # ~> 8.1
```

Without them, rendering a `tel_field` raises a `LoadError` that names the missing gem.

## Contributing
Contribution directions go here.

## License
The gem is available as open source under the terms of the [MIT License](https://opensource.org/licenses/MIT).
