/**
 * @file carplay_adapter.cpp
 * @brief CarPlay adapter implementation - includes header for compilation
 */

#include "carplay/carplay_adapter.hpp"

namespace phone_projection {
namespace carplay {

// This file exists to provide a compilation unit for the CarPlay adapter
// The actual implementation is in the header file (header-only design for mock)
// This ensures the REGISTER_ADAPTER macro is instantiated in a translation unit

// Force instantiation of registration function
void force_carplay_adapter_registration() {
    register_carplay_adapter();
}

} // namespace carplay
} // namespace phone_projection