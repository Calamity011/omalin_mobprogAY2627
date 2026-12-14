# omalin_mobprog

Lab_Act0
Discussion
The primary challenge that I encountered was setting up the flutter bin in the path. I immediately start
from the start and finally am able to place it to the path by going to the file folder in the flutter then copy
the path and paste it in the path variables. I have also got into a problem with setting the device, but after
some time I finally figure out how to set it up by following the symbol in the instruction.

These challenges helped me to realize how complicated and how simple it can be when you have an
idea of the application you are doing. In the future, if I would install it in my own computer, I would install
the SDK in an easy to find location so that I won't have any problem when locating it and putting it in the
path. Furthermore, when encountering with the license error when running flutter doctor -v, you should
just run the provided code line and just enter "y" to the two questions and then run flutter doctor -v again
and it will all be set.


Lab_Act1
Discussion
In order to integrate an image into the newsfeed_card.dart, I used the haslmage variable to determine
whether a post should display an image if there is an image provided, and it would display a default
image if there is no image. I also changed the name of the first user into "Calamity" and added a profile
picture to it, thus changing the postContent into "Cleaning Done !! ". I changed the second user's name as
well into "Minty" and also added a profile picture. I also changed the postedContent into "Kicking off the
holiday season with a workout!" and change the imageUrl. This activity has been super struggling for me since I
have to be mindful of all the assets and tools the flutter has and has not, one lacking tool and a lot of error would
occur. Not gonna lie, I got a lot of help from Al since I got Al explain every part of the code just so I can understand
what each part do.

Lab_Act2
For this activity, I upgraded my social media app by adding a Notification screen, 10 posts, and 20 notifications.At first, I thought that I could just cop and paste the same code over and over and just replace the picture, profile pic and the text in it, but the same thing would just make the code a mess. So I just take a different approach and made a data file which hold all the data files, like the post and notification, plus used a ListView.builder and ListView.separated to make the cards automatically. This way, if I want to add or edit a post, I only change one line in the data file and the screen updates by itself. It was my first time doing it this way, and honestly it made the code much shorter and cleaner.

For the posts, I made the card flexible. Each post has its own number of likes, number of comments, date, and a hasImage option that decides whether it shows a picture or not. I also made a separate file called app_images.dart where all the picture names are kept, so if I want to change a picture, I only edit one line instead of searching through the whole project. I also added placeholder images so the app doesn't crash when a picture is missing.

As for the hard part, it took me a lot longer than expected because on my pc I can't run the program since the emulator kept on crashing and even the web emulator is not working. I also had a hard time making the pictures connect to the app_image.dart and sample_data.dart to the screens. Only when I scan all of the names did I finally able to make it connect to one another. I also had a difficult time with the pubspec.yaml. It always pop up as a problem on my end. But eventually, I made it work by deleting some of it. In the next time I work on this, I'll try to bring it back so I can still keep on what is stated in the project.


Lab_Act3
I was able to improve my Flutter application by customizing the Profile Screen and integrating different reusable widgets. I reused the previously created PostCard widget to display posts on my profile screen, which helped maintain a consistent design with the Newsfeed Screen. I also used the CustomButton widget for the Follow and Message buttons. Additionally, I customized my profile name, followers, and following counts, added an About tab containing personal information, and created a Photos tab using GridView to display images.

The challenge I faced was integrating the existing widgets into another screen while making sure that they work. I also have to consider how to display both asset images and network images in the newsfeed and notification screens. 

To address these challenges, I reused the existing widgets instead of creating new ones with the same functionality. I also improved the image handling by adding conditions for asset and network images, along with a fallback whenever an image path was empty or an image could not be loaded. For the Profile Screen, I used TabBar and TabBarView to organize the Posts, About, and Photos sections. I also used GridView to arrange the photos in a grid layout.


Lab_Act4
For this activity, I improved my Kwentuhan social media application by making the post clickable, connecting all 20 notif to their corresponding posts. I also made the notificcation profile icons so it can displays the user's image. One of the important changes I made was adding a postIndex to the NotificationData class. This allows every notification to identify which post it should open. Instead of manually creating navigation for every notification, I used the same reusable CustomInfo widget and passed an onTap function to it. This made the code cleaner and easier to maintain.

I also made the PostCard clickable using InkWell and Navigator.push with MaterialPageRoute. Whenever I click a post, it opens its corresponding DetailScreen, where I can see the post information and interact with the Like button. The like counter increases when I click Like and decreases when I click it again to remove my like.

Named Routes allow developers to assign a specific naame to a screen inside the routes property of MaterialApp, we can navigate to  the screen using Navigator.pushNamed() and providing its route name. While MaterialPageRoute allows us to navigate directly to another screen by providing its widget inside the builder property. I used this to open DetailScreeen and pass the selected PostData object. 

A default or unnamed constructor is the constructor that uses the class name without an additional constructor name. A named constructor is a constructor that has an additional identifier after the class name. Named constructors are useful when a class needs different ways of creating objects. In Dart, constructors can also use named parameters to make it easier to pass values. For example, the PostData constructor uses named parameters such as userName, content, date, and likes. When creating an object, we can specify the value of each parameter by using its name.
