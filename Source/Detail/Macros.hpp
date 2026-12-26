// Copyright (c) 2027 Xenon Interactive. All rights reserved.
#ifndef xenon_header_guard_detail_macros
#define xenon_header_guard_detail_macros

#ifdef __clang__

#pragma clang diagnostic ignored "-Wdollar-in-identifier-extension"

#define xenon_shadow_push_private_and_secret_do_not_use \
_Pragma("clang diagnostic push") \
_Pragma("clang diagnostic ignored \"-Wshadow\"")

#define xenon_shadow_pop_private_and_secret_do_not_use \
_Pragma("clang diagnostic pop")

#define xenon_function_name_private_and_secret_do_not_use \
::Xenon::Detail::StructuralString{__PRETTY_FUNCTION__}

#define xenon_unreliable_push_private_and_secret_do_not_use \
xenon_shadow_push_private_and_secret_do_not_use

#define xenon_unreliable_pop_private_and_secret_do_not_use \
xenon_shadow_pop_private_and_secret_do_not_use

#elifdef _MSC_VER

#define xenon_shadow_push_private_and_secret_do_not_use \
__pragma(warning(push)) \
__pragma(warning(disable : 4456)) \
__pragma(warning(disable : 4459))

#define xenon_shadow_pop_private_and_secret_do_not_use \
__pragma(warning(pop))

#define xenon_function_name_private_and_secret_do_not_use \
::Xenon::Detail::StructuralString<__FUNCSIG__>{}

#define xenon_unreliable_push_private_and_secret_do_not_use \
xenon_shadow_push_private_and_secret_do_not_use

#define xenon_unreliable_pop_private_and_secret_do_not_use \
xenon_shadow_pop_private_and_secret_do_not_use

#else

#define xenon_shadow_push_private_and_secret_do_not_use \
_Pragma("GCC diagnostic push") \
_Pragma("GCC diagnostic ignored \"-Wshadow\"")

#define xenon_shadow_pop_private_and_secret_do_not_use \
_Pragma("GCC diagnostic pop")

#define xenon_function_name_private_and_secret_do_not_use \
::Xenon::Detail::StructuralString<__PRETTY_FUNCTION__>{}

#define xenon_unreliable_push_private_and_secret_do_not_use

#define xenon_unreliable_pop_private_and_secret_do_not_use

#endif

#endif