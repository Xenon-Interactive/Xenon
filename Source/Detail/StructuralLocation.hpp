// Copyright (c) 2027 Xenon Interactive. All rights reserved.
#ifndef xenon_header_guard_detail_structural_location
#define xenon_header_guard_detail_structural_location
#include "Detail/StructuralString.hpp"

namespace Xenon::Detail
{
    template<
        StructuralString file = StructuralString{""},
        std::size_t line = 0uz,
        std::size_t column = 0uz,
        StructuralString function = StructuralString{""}
    >
    struct [[nodiscard]] StructuralLocation final
    {
        constexpr ~StructuralLocation() noexcept = default;

        explicit consteval StructuralLocation() noexcept = default;

        consteval StructuralLocation(const StructuralLocation& other) noexcept = default;

        consteval StructuralLocation(StructuralLocation&& other) noexcept = default;

        StructuralLocation& operator=(const StructuralLocation&) = delete;

        StructuralLocation& operator=(StructuralLocation&&) = delete;

        [[nodiscard]] static consteval auto global() noexcept -> bool
        {
            return file == StructuralString{""};
        }

        [[nodiscard]] static consteval auto within_requires() noexcept -> bool
        {
            return function == StructuralString{""};
        }

        [[nodiscard]] static consteval auto location() noexcept
        {
            return
                StructuralString{"'"} +
                file +
                ':' +
                natural_transform<line>() +
                ':' +
                natural_transform<column>() +
                '\''
            ;
        }

        [[nodiscard]] static consteval auto location_with_function() noexcept
        {
            return
                StructuralString{"'"} +
                file +
                ':' +
                natural_transform<line>() +
                ':' +
                natural_transform<column>() +
                "' @ '" +
                function +
                '\''
            ;
        }
    };
}

inline constexpr ::Xenon::Detail::StructuralLocation
xenon_safe_location_object_private_and_secret_do_not_use;

#endif