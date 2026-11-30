import assert from "node:assert/strict";
import { test } from "node:test";
import React from "react";
import { renderToStaticMarkup } from "react-dom/server";
import { DenPasswordInput } from "./password-input";

test("DenPasswordInput renders as a password input by default with toggle button", () => {
  const html = renderToStaticMarkup(
    <DenPasswordInput
      name="password"
      placeholder="Enter password"
      value="secret123"
      readOnly
    />
  );

  assert.ok(html.includes('type="password"'), "input type should default to password");
  assert.ok(html.includes('data-testid="password-toggle-button"'), "contains toggle button");
  assert.ok(html.includes('aria-label="Show password"'), "toggle button aria-label should be Show password");
  assert.ok(html.includes('placeholder="Enter password"'), "preserves input props");
});

test("DenPasswordInput renders as text when defaultVisible is true", () => {
  const html = renderToStaticMarkup(
    <DenPasswordInput
      defaultVisible={true}
      name="password"
      value="secret123"
      readOnly
    />
  );

  assert.ok(html.includes('type="text"'), "input type should be text when defaultVisible is true");
  assert.ok(html.includes('aria-label="Hide password"'), "toggle button aria-label should be Hide password");
});

test("DenPasswordInput supports custom toggleTestId and className", () => {
  const html = renderToStaticMarkup(
    <DenPasswordInput
      className="den-input"
      toggleTestId="my-toggle"
      readOnly
    />
  );

  assert.ok(html.includes('data-testid="my-toggle"'));
  assert.ok(html.includes("den-input"));
  assert.ok(html.includes("!pr-11"));
});

test("DenPasswordInput disables the toggle button when disabled is true", () => {
  const html = renderToStaticMarkup(
    <DenPasswordInput
      disabled={true}
      readOnly
    />
  );

  assert.ok(html.includes('disabled=""'));
});
