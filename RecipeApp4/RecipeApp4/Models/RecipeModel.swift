//
//  RecipeModel.swift
//  RecipeApp4
//
//  Created by Senuri on 2025-08-19.
//
import Foundation


enum Category: String, CaseIterable, Identifiable{
    var id: String{self.rawValue}
    case breakfast = "Breakfast"
    case drink = "Smoothies"
    case snack = "Snack"
    case soup = "Soup"
    case dinner = "Dinner"
    case main = "Main"
    case dessert = "Dessert"


}

struct Recipe: Identifiable{

    let id = UUID()
    let name: String
    let image: String
    let description: String
    let ingredients: String
    let directions: String
    let category: Category.RawValue
    let url: String
    
    
    var isFavorite: Bool = false



}

extension Recipe{
    static let all: [Recipe] = [
        Recipe(
    
        
        name: "Tortilla Breakfast Wrap",
        image: "https://food.fnr.sndimg.com/content/dam/images/food/fullset/2020/10/14/0/FNK_TORTILLA_BREAKFAST_WRAP_H_f_s4x3.jpg.rend.hgtvcom.511.288.suffix/1602696910893.webp",
        
        description: "Inspired by the Egg and Cheese Bread Omelet, we made a complete breakfast wrap--tortilla, eggs, spinach, cheese and ham included--entirely in one skillet, for a go-to dish you can make in a hurry. Enjoy right out of the pan or with a few dashes of your favorite hot sauce.",
        
        ingredients: "2 large eggs, sher salt and freshly ground black pepper, tablespoon unsalted butter, One 8-inch whole-wheat tortilla, 1/3 cup lightly packed baby spinach, 2 slices American cheese, 2 thin slices deli Black Forest ham",
        
        directions: "Melt the butter in a medium nonstick skillet over medium heat. Pour in the egg mixture and swirl the skillet to coat the bottom. Working quickly, dip the tortilla in the eggs, then flip it over and place it back in the skillet (both sides should be coated in egg). Season with another pinch of salt. Continue to cook the eggs until they are completely set on the bottom, 1 to 2 minutes. Slide a large rubber or silicone spatula under the tortilla and flip the whole tortilla and egg over in one single motion. Scatter the spinach on the half of the tortilla that's closest to you, then top with the cheese and finally the ham. Continue to cook until the bottom is golden brown, about 1 minute more. Remove from the heat and slide onto a plate.  ",
        category:"Breakfast",
        url:"https://www.foodnetwork.com/recipes/food-network-kitchen/baked-feta-pasta-9867689"
        ),
        
        Recipe(

        name: "French Toast",
        
        image: "https://food.fnr.sndimg.com/content/dam/images/food/fullset/2008/3/26/0/IE0309_French-Toast.jpg.rend.hgtvcom.1280.720.suffix/1431730431340.webp",
        
        description: "Brioche and challah bread make the best French toast. Both are already so eggy that once dipped in the batter and griddled in butter they become custard-like on the inside. The nicely browned and caramelized outside is thanks in part to the added sugar in the egg mixture",
        
        ingredients: "4 tablespoons butter, 4 eggs,1/4 cup milk ",
        
        directions: "In a 10-inch or 12-inch skillet, melt butter over medium heat. Whisk together cinnamon mixture, eggs, milk, and vanilla and pour into a shallow container such as a pie plate. Dip bread in egg mixture. Fry slices until golden brown, then flip to cook the other side. Serve with syrup.",
        
        category: "Breakfast",
        
        url: "https://www.foodnetwork.com/recipes/robert-irvine/french-toast-recipe-1951408"
        
        ),
        

        
        Recipe(

        name: "Frozen Fruit Smoothie",
        
        image: "https://food.fnr.sndimg.com/content/dam/images/food/fullset/2004/4/13/0/bw2c06_fruit_smoothie.jpg.rend.hgtvcom.1280.720.suffix/1440103020308.webp",
        
        description: "The best healthiest smoothie",
        
        ingredients:"1 frozen banana, peeled and sliced, 2 cups frozen strawberries, raspberries, or cherries, 1 cup milk, 1/2 cup plain or vanilla yogurt, 1/2 cup freshly squeezed orange juice",
        
        directions:"Put all the ingredients in a blender and process until smooth. Pour into glasses and serve. Cooks note: For non-dairy smoothies, substitute 1 cup rice milk for the milk and yogurt. Or, use soy yogurt or milk instead of dairy.",
        
        category: "Smoothies",
        url: "https://www.foodnetwork.com/recipes/food-network-kitchen/frozen-fruit-smoothies-recipe-1914927"
        ),
        
        
        
        Recipe(

        name:" Pizza Snacks",
        image: "https://food.fnr.sndimg.com/content/dam/images/food/fullset/2010/1/22/0/0127196_Pizza-Snacks_s4x3.jpg.rend.hgtvcom.1280.720.suffix/1371591065128.webp",
        
        description: "For pizza lovers",
        
        ingredients:"2 whole wheat English muffins, sliced, 1/4 cup marinara sauce, 1/4 cup diced bell pepper, 1/4 cup sliced black olives, 4 -5 fresh basil leaves, roughly chopped",
        
        directions:"For the vinaigrette, whisk together the garlic, oregano, mustard, vinegar, salt and pepper in a small bowl. Still whisking, slowly add the olive oil to make an emulsion. Pour the vinaigrette over the vegetables. Add the feta and olives and toss lightly. Set aside for 30 minutes to allow the flavors to blend. Serve at room temperature..",
        
        category: "Snack",
        url: "https://food.fnr.sndimg.com/content/dam/images/food/fullset/2017/12/10/0/WU1711H_Tater-Tot-Breakfast-Casserole_s4x3.jpg.rend.hgtvcom.1280.720.suffix/1568222165812.webp"
        
        ),
        
        
        
        Recipe(

        name:" Mozzarella Sticks",
        image: "https://food.fnr.sndimg.com/content/dam/images/food/fullset/2012/4/11/0/EI1D01_mozzarella-sticks_s4x3.jpg.rend.hgtvcom.1280.720.suffix/1382545262464.webp",
        
        description: "cheese lovers",
        
        ingredients:"2 whole wheat English muffins, sliced, 1/4 cup marinara sauce, 1/4 cup diced bell pepper, 1/4 cup sliced black olives, 4 -5 fresh basil leaves, roughly chopped",
        
        directions:"For the vinaigrette, whisk together the garlic, oregano, mustard, vinegar, salt and pepper in a small bowl. Still whisking, slowly add the olive oil to make an emulsion. Pour the vinaigrette over the vegetables. Add the feta and olives and toss lightly. Set aside for 30 minutes to allow the flavors to blend. Serve at room temperature..",
        
        category: "Snack",
        url: "https://www.foodnetwork.com/recipes/giada-de-laurentiis/mozzarella-sticks-recipe-1953577"
        
        ),
        
        
        
        Recipe(

        name: " Chicken Noodle Soup ",
        image: "https://food.fnr.sndimg.com/content/dam/images/food/fullset/2011/8/10/0/Thanksgiving-2011_FO1D40-chicken-noodle-soup_s4x3.jpg.rend.hgtvcom.1280.720.suffix/1384541155633.webp",
        
        description: "This soup stores and freezes very well. Cool leftovers to room temperature first and refrigerate for 3 to 4 days or transfer them to airtight containers and freeze for up to 3 months. You can thaw frozen soup in the refrigerator, microwave or in a saucepan on the stovetop.",
        
        ingredients:"4 fresh thyme sprigs, 1 bay leaf, 2 quarts chicken stock, recipe follows, 8 ounces dried wide egg noodles, 1 1/2 cups shredded cooked chicken",
        
        directions:"Place a soup pot over medium heat and coat with the oil. Add the onion, garlic, carrots, celery, thyme and bay leaf. Cook and stir for about 6 minutes, until the vegetables are softened but not browned. Pour in the chicken stock and bring the liquid to a boil. Add the noodles and simmer for 5 minutes until tender. Fold in the chicken, and continue to simmer for another couple of minutes to heat through; season with salt and pepper. Sprinkle with chopped parsley before serving.",
        
        category:"Soup",
        
        url: "https://www.foodnetwork.com/recipes/tyler-florence/chicken-noodle-soup-recipe0-1941332"
        ),
        
        
        Recipe(

        name: "Chicken Carbonara",
        
        image: "https://food.fnr.sndimg.com/content/dam/images/food/fullset/2008/12/4/0/98512_Chicken_Pasta_Carbo_s4x3.jpg.rend.hgtvcom.1280.720.suffix/1395417645905.webp",
        
        description:" For carbonara lovers",
        ingredients: "2 teaspoons olive oil, 4 ounces thinly sliced pancetta chopped, 2 teaspoons minced garlic, 2 1/2 cups whipping cream",
        
        directions: "Add the chicken to the pan with the pancetta and stir to combine. Next, add the spaghetti and the cream mixture and toss over medium-low heat until the chicken is heated through and the sauce coats the spaghetti thickly, about 4 minutes (do not boil or you might end up scrambling the eggs). Season the pasta, to taste, with pepper and salt if needed (the pancetta will likely add all the salt you need). Transfer the pasta to a large wide serving bowl. Sprinkle the walnuts and lemon zest over, and serve.",
        
        category: "Dinner",
        
        url: "https://www.foodnetwork.com/recipes/giada-de-laurentiis/chicken-carbonara-recipe-1944377"
        ),
        
        Recipe(

        name: "Tater Tot Casserole",
        
        image: "https://food.fnr.sndimg.com/content/dam/images/food/fullset/2017/12/10/0/WU1711H_Tater-Tot-Breakfast-Casserole_s4x3.jpg.rend.hgtvcom.1280.720.suffix/1568222165812.webp",
        
        description: "your favorite dessert",
        
        ingredients: "12 fresh strawberries, hulled,6 marshmallows, 6 brownie bites, Chocolate syrup, for garnish ",
        
        directions: "Assemble six skewers as follows: 1 strawberry, 1 marshmallow, 1 brownie bite and 1 strawberry (to cover the pointed end of the skewer). Place skewers on a serving platter and drizzle generously with chocolate syrup.",
        
        category: "Dinner",
        
        url: "https://www.foodnetwork.com/recipes/dessert-kiddie-kebabs-5399550"
        
        ),
        
        Recipe(

        name: "Greek Salad",
        image: "https://food.fnr.sndimg.com/content/dam/images/food/fullset/2010/4/23/0/BX0204_greek-salad_s4x3.jpg.rend.hgtvcom.1280.720.suffix/1529943050536.webp",
        description: "Healty salad",
        ingredients: "1 red bell pepper, large-diced, 1 yellow bell pepper, large-diced, 1 pint cherry or grape tomatoes, halved, 1/2 red onion, sliced in half-rounds",
    directions: "Place the cucumber, peppers, tomatoes and red onion in a large bowl.For the vinaigrette, whisk together the garlic, oregano, mustard, vinegar, salt and pepper in a small bowl. Still whisking, slowly add the olive oil to make an emulsion. Pour the vinaigrette over the vegetables. Add the feta and olives and toss lightly. Set aside for 30 minutes to allow the flavors to blend. Serve at room temperature.",
        category: "Main",
    url:"https://www.foodnetwork.com/recipes/ina-garten/greek-salad-recipe-1948517"
        
        ),
        
        Recipe(

        name: "Dessert Kiddie Kebabs",
        
        image: "https://food.fnr.sndimg.com/content/dam/images/food/fullset/2018/8/14/0/KC1804_Dessert-Kiddie-Kebab_s4x3.jpg.rend.hgtvcom.826.620.suffix/1534270613881.webp",
        
        description: "your favorite dessert",
        
        ingredients: "12 fresh strawberries, hulled,6 marshmallows, 6 brownie bites, Chocolate syrup, for garnish ",
        
        directions: "Assemble six skewers as follows: 1 strawberry, 1 marshmallow, 1 brownie bite and 1 strawberry (to cover the pointed end of the skewer). Place skewers on a serving platter and drizzle generously with chocolate syrup.",
        
        category: "Dessert",
        
        url: "https://www.foodnetwork.com/recipes/dessert-kiddie-kebabs-5399550"
        
        ),
        
        Recipe(

        name: "Chocolate Peanut Butter Cookies",
        
        image: "https://food.fnr.sndimg.com/content/dam/images/food/fullset/2022/01/28/0/FPLF114FH_mary-berg-no-bake-chocolate-peanut-butter-cookies-2_s4x3.jpg.rend.hgtvcom.826.620.suffix/1643383916259.webp",
        
        description: "your favorite dessert",
        
        ingredients: "1/4 cup milk (60 milliliters), hulled,6 marshmallows, 6 brownie bites, Chocolate syrup, for garnish ",
        
        directions: "Immediately drop about 24 rounded tablespoons onto the prepared baking sheets and allow the cookies to cool and set for about 15 minutes. The cookies will keep in a sealed container at room temperature for 1 week. If you’d like a chewier cookie, store in the fridge.",
        
        category: "Dessert",
        
        url: "https://www.foodnetwork.com/recipes/no-bake-chocolate-peanut-butter-cookies-12297190"
        
        ),
        
        Recipe(

        name: "Shortbread Cookies",
        
        image: "https://food.fnr.sndimg.com/content/dam/images/food/fullset/2011/11/12/0/12-Days-of-Cookies_shortbread-008_s4x3.jpg.rend.hgtvcom.1280.720.suffix/1387468611915.webp",
        
        description: "your favorite dessert",
        
        ingredients: "1 cup sugar, plus extra for sprinkling, 1 teaspoon pure vanilla extract, 3 1/2 cups all-purpose flour",
        
        directions: "In the bowl of an electric mixer fitted with a paddle attachment, mix together the butter and 1 cup of sugar until they are just combined. Add the vanilla. In a medium bowl, sift together the flour and salt, then add them to the butter-and-sugar mixture. Mix on low speed until the dough starts to come together. Dump onto a surface dusted with flour and shape into a flat disk. Wrap in plastic and chill for 30 minutes.",
        
        category: "Dessert",
        
        url: "https://www.foodnetwork.com/recipes/ina-garten/shortbread-cookies-recipe-1945855"
        
        )
    
        ]
    }



