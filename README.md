# corpuz_comprog3

Flutter Enhancement Project project.

I integrated the custom widgets (PostCard, CustomButton, CustomInfo, and CustomText) into profile_screen.dart by importing them from the widgets folder and passing my own data like my name, follower count, and posts into their parameters.
The main challenges I ran into were broken imports after renaming the old widget files, a scrolling error when putting the GridView photos tab inside the profile screen, and handling missing images. I fixed these by updating all the import paths, adding shrinkWrap: true and NeverScrollableScrollPhysics() to the GridView, and adding fallback checks for empty or broken image links.