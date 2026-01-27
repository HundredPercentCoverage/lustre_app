import gleam/int
import lustre
import lustre/attribute
import lustre/element.{type Element}
import lustre/element/html
import lustre/event

pub fn main() -> Nil {
  let app = lustre.simple(init, update, view)
  let assert Ok(_) = lustre.start(app, "#app", Nil)

  Nil
}

// State / Model
type Model =
  Int

fn init(_) -> Model {
  0
}

// Actions / Update
type Action {
  Increment
  Decrement
}

fn update(model: Model, action: Action) -> Model {
  case action {
    Increment -> model + 1
    Decrement -> model - 1
  }
}

// View
fn view(model: Model) -> Element(Action) {
  let count = int.to_string(model)

  html.div(
    [
      attribute.class(
        "w-full h-full flex flex-row items-center justify-between p-12",
      ),
    ],
    [
      html.button(
        [event.on_click(Increment), attribute.class("cursor-pointer")],
        [html.text("+")],
      ),
      html.p([], [html.text(count)]),
      html.button(
        [event.on_click(Decrement), attribute.class("cursor-pointer")],
        [html.text("-")],
      ),
    ],
  )
}
