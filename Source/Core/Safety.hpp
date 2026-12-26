// Copyright (c) 2027 Xenon Interactive. All rights reserved.
#ifndef xenon_header_guard_core_safety
#define xenon_header_guard_core_safety
#include <source_location>
#include "Detail/Macros.hpp"
#include "Detail/StructuralLocation.hpp"

namespace Xenon::Detail
{
    template<bool safe = true>
    struct [[nodiscard]] Safety final
    {
        constexpr ~Safety() noexcept = default;

        explicit consteval Safety() noexcept = default;

        consteval Safety(const Safety& other) noexcept = default;

        consteval Safety(Safety&& other) noexcept = default;

        Safety& operator=(const Safety&) = delete;
        
        Safety& operator=(Safety&&) = delete;

        [[nodiscard]] explicit consteval operator bool() const noexcept
        {
            return safe;
        }

        template<StructuralString pwd>
        [[nodiscard]] static consteval auto do_not_use() noexcept -> Safety
        {
            static_assert(
                pwd == "0123456789abcdefghijklmnopqrstuvwxyz",
                "please do not manually construct this type"
            );
            return Safety{};
        }
        
        template<StructuralLocation block, StructuralLocation current>
        [[nodiscard]] static consteval auto check() noexcept -> Safety<false>
        {
            if constexpr(safe)
            {
                #if __cpp_static_assert >= 202306L
                if constexpr(current.within_requires())
                {
                    if constexpr(block.global())
                        static_assert(false,
                            StructuralString{"\n"} +
                            current.location() +
                            " error:\n\t"
                            "call to an unreliable function from the implicitly safe context "
                            "requires an unsafe block"
                        );
                    else
                        static_assert(false,
                            StructuralString{"\n"} +
                            current.location() +
                            " error:\n\t"
                            "call to an unreliable function from the safe context declared in " +
                            block.location_with_function() +
                            " requires an unsafe block"
                        );
                }
                else if constexpr(block.global())
                    static_assert(false,
                        StructuralString{"\n"} +
                        current.location_with_function() +
                        " error:\n\t"
                        "call to an unreliable function from the implicitly safe context requires "
                        "an unsafe block"
                    );
                else
                    static_assert(false,
                        StructuralString{"\n"} +
                        current.location_with_function() +
                        " error:\n\t"
                        "call to an unreliable function from the safe context declared in " +
                        block.location_with_function() +
                        " requires an unsafe block"
                    );
                #else
                static_assert(false,
                    "\nerror:\n\t"
                    "call to an unreliable function requires an unsafe block"
                );
                #endif
            }
            return Safety<false>{};
        }
    };
}

inline constexpr ::Xenon::Detail::Safety xenon_safety_object_private_and_secret_do_not_use;

#define $safety \
static_cast<bool>(xenon_safety_object_private_and_secret_do_not_use)

#define $_list(...) \
{ \
    decltype(xenon_safety_object_private_and_secret_do_not_use)::template check< \
        xenon_safe_location_object_private_and_secret_do_not_use, \
        ::Xenon::Detail::StructuralLocation< \
            ::Xenon::Detail::StructuralString{__FILE__}, \
            __LINE__, \
            ::std::source_location::current().column() \
        >{} \
    >() \
    __VA_OPT__(,) __VA_ARGS__ \
}

#define $_subscript(...) \
[ \
    decltype(xenon_safety_object_private_and_secret_do_not_use)::template check< \
        xenon_safe_location_object_private_and_secret_do_not_use, \
        ::Xenon::Detail::StructuralLocation< \
            ::Xenon::Detail::StructuralString{__FILE__}, \
            __LINE__, \
            ::std::source_location::current().column() \
        >{} \
    >() \
    __VA_OPT__(,) __VA_ARGS__ \
]

#define $_(...) \
( \
    decltype(xenon_safety_object_private_and_secret_do_not_use)::template check< \
        xenon_safe_location_object_private_and_secret_do_not_use, \
        ::Xenon::Detail::StructuralLocation< \
            ::Xenon::Detail::StructuralString{__FILE__}, \
            __LINE__, \
            ::std::source_location::current().column() \
        >{} \
    >() \
    __VA_OPT__(,) __VA_ARGS__ \
)

#define $list(...) \
{ \
    decltype(xenon_safety_object_private_and_secret_do_not_use)::template check< \
        xenon_safe_location_object_private_and_secret_do_not_use, \
        ::Xenon::Detail::StructuralLocation< \
            ::Xenon::Detail::StructuralString{__FILE__}, \
            __LINE__, \
            ::std::source_location::current().column(), \
            xenon_function_name_private_and_secret_do_not_use \
        >{} \
    >() \
    __VA_OPT__(,) __VA_ARGS__ \
}

#define $subscript(...) \
[ \
    decltype(xenon_safety_object_private_and_secret_do_not_use)::template check< \
        xenon_safe_location_object_private_and_secret_do_not_use, \
        ::Xenon::Detail::StructuralLocation< \
            ::Xenon::Detail::StructuralString{__FILE__}, \
            __LINE__, \
            ::std::source_location::current().column(), \
            xenon_function_name_private_and_secret_do_not_use \
        >{} \
    >() \
    __VA_OPT__(,) __VA_ARGS__ \
]

#define $(...) \
( \
    decltype(xenon_safety_object_private_and_secret_do_not_use)::template check< \
        xenon_safe_location_object_private_and_secret_do_not_use, \
        ::Xenon::Detail::StructuralLocation< \
            ::Xenon::Detail::StructuralString{__FILE__}, \
            __LINE__, \
            ::std::source_location::current().column(), \
            xenon_function_name_private_and_secret_do_not_use \
        >{} \
    >() \
    __VA_OPT__(,) __VA_ARGS__ \
)

#define $unreliable_self(self, ...) \
( \
    this auto self, \
    xenon_unreliable_push_private_and_secret_do_not_use \
    [[maybe_unused]] const ::Xenon::Detail::Safety<false> \
    xenon_safety_object_private_and_secret_do_not_use \
    xenon_unreliable_pop_private_and_secret_do_not_use \
    __VA_OPT__(,) __VA_ARGS__ \
)

#define $unreliable(...) \
( \
    xenon_unreliable_push_private_and_secret_do_not_use \
    [[maybe_unused]] const ::Xenon::Detail::Safety<false> \
    xenon_safety_object_private_and_secret_do_not_use \
    xenon_unreliable_pop_private_and_secret_do_not_use \
    __VA_OPT__(,) __VA_ARGS__ \
)

#define $safe \
xenon_shadow_push_private_and_secret_do_not_use \
if constexpr( \
    [[maybe_unused]] static constexpr ::Xenon::Detail::StructuralLocation< \
        ::Xenon::Detail::StructuralString{__FILE__}, \
        __LINE__, \
        ::std::source_location::current().column(), \
        xenon_function_name_private_and_secret_do_not_use \
    > xenon_safe_location_object_private_and_secret_do_not_use; true \
) \
    if constexpr( \
        [[maybe_unused]] static constexpr ::Xenon::Detail::Safety \
        xenon_safety_object_private_and_secret_do_not_use; true \
    ) \
xenon_shadow_pop_private_and_secret_do_not_use

#define $unsafe \
xenon_shadow_push_private_and_secret_do_not_use \
if constexpr( \
    [[maybe_unused]] static constexpr ::Xenon::Detail::Safety<false> \
    xenon_safety_object_private_and_secret_do_not_use; true \
) \
xenon_shadow_pop_private_and_secret_do_not_use

#endif