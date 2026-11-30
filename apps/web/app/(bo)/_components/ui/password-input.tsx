"use client";

import React, {
  forwardRef,
  useState,
  type ElementType,
  type InputHTMLAttributes,
  type MouseEvent,
} from "react";
import { Eye, EyeOff } from "lucide-react";

export type DenPasswordInputProps = Omit<InputHTMLAttributes<HTMLInputElement>, "type"> & {
  type?: "password" | "text";
  icon?: ElementType<{ size?: number; className?: string }>;
  iconSize?: number;
  disabled?: boolean;
  containerClassName?: string;
  toggleTestId?: string;
  defaultVisible?: boolean;
  visible?: boolean;
  onVisibleChange?: (visible: boolean) => void;
};

const ICON_BUTTON = [
  "flex h-8 w-8 items-center justify-center rounded-md text-gray-500 transition-colors duration-150 ease-out",
  "hover:text-gray-900 disabled:cursor-not-allowed disabled:opacity-40",
  "outline-hidden focus-visible:ring-2 focus-visible:ring-gray-900/20",
].join(" ");

export const DenPasswordInput = forwardRef<HTMLInputElement, DenPasswordInputProps>(
  function DenPasswordInput(
    {
      icon: Icon,
      iconSize = 16,
      disabled = false,
      className,
      containerClassName,
      toggleTestId = "password-toggle-button",
      defaultVisible = false,
      visible: controlledVisible,
      onVisibleChange,
      ...rest
    },
    ref
  ) {
    const [uncontrolledVisible, setUncontrolledVisible] = useState(defaultVisible);
    const isVisible = controlledVisible !== undefined ? controlledVisible : uncontrolledVisible;

    const toggleVisibility = () => {
      const next = !isVisible;
      if (controlledVisible === undefined) {
        setUncontrolledVisible(next);
      }
      onVisibleChange?.(next);
    };

    const handleToggleMouseDown = (event: MouseEvent<HTMLButtonElement>) => {
      event.preventDefault();
    };

    const isLargeIcon = iconSize > 16;
    const iconLeft = isLargeIcon ? "left-5" : "left-3";
    const iconPl = Icon
      ? className?.includes("pl-")
        ? ""
        : isLargeIcon
          ? "pl-14"
          : "pl-9"
      : "";

    const hasFlex1 = className?.includes("flex-1");
    const minWClass = className?.split(/\s+/).find((c) => c.startsWith("min-w-"));
    const maxWClass = className?.split(/\s+/).find((c) => c.startsWith("max-w-"));

    const isDenInputClass = className?.includes("den-input");
    const baseClasses = isDenInputClass
      ? "!pr-11"
      : [
          "w-full rounded-lg border border-gray-200 bg-white",
          "h-[42px] px-4 text-[14px] leading-5 text-gray-900",
          "outline-hidden transition-all placeholder:text-gray-400",
          "focus:border-gray-300 focus:ring-2 focus:ring-gray-900/5",
          "pr-11",
        ].join(" ");

    const inputClasses = [
      baseClasses,
      disabled ? "cursor-not-allowed opacity-60" : "",
      iconPl,
      className ?? "",
    ]
      .filter(Boolean)
      .join(" ");

    const wrapperClasses = [
      "relative",
      hasFlex1 ? "flex-1" : "w-full",
      minWClass,
      maxWClass,
      containerClassName,
    ]
      .filter(Boolean)
      .join(" ");

    return (
      <div className={wrapperClasses}>
        {Icon ? (
          <div
            className={`pointer-events-none absolute inset-y-0 ${iconLeft} flex items-center`}
          >
            <Icon
              size={iconSize}
              className={disabled ? "text-gray-300" : "text-gray-400"}
              aria-hidden="true"
            />
          </div>
        ) : null}

        <input
          {...rest}
          ref={ref}
          type={isVisible ? "text" : "password"}
          disabled={disabled}
          className={inputClasses}
        />

        <div className="absolute right-1.5 top-1/2 -translate-y-1/2 flex items-center">
          <button
            type="button"
            onClick={toggleVisibility}
            onMouseDown={handleToggleMouseDown}
            disabled={disabled}
            aria-label={isVisible ? "Hide password" : "Show password"}
            aria-pressed={isVisible}
            title={isVisible ? "Hide password" : "Show password"}
            data-testid={toggleTestId}
            className={ICON_BUTTON}
          >
            {isVisible ? (
              <EyeOff size={16} strokeWidth={1.5} aria-hidden="true" />
            ) : (
              <Eye size={16} strokeWidth={1.5} aria-hidden="true" />
            )}
          </button>
        </div>
      </div>
    );
  }
);

export const PasswordInput = DenPasswordInput;
