#ifndef TOJI_RECIPE_HH
#define TOJI_RECIPE_HH

#include "processor.hh"

namespace toji {
struct Resolution {
    std::string plan;
    std::string checks;
    std::string intent;
    std::string aligned;
};
std::string recipe_inputs(const std::string& recipe);
std::string recipe_reference(const Document& input);
std::string check_recipe_input(const std::string& recipe, const std::string& id, const Document& input);
}
#endif
