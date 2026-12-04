# Undeliverable Trajectory
Undeliverable Trajectory is a roguelike video game about making deliveries on an alien planet featuring dinosaurs and robots. There are various deliveries for you to pick at the beginning of a run. Each requires you to carry different cargo various distances to complete. While completing a delivery, you'll be faced with various encounters against dinosaurs, robots, and the planet's terrain. More distant deliveries will require you to complete more encounters in order to reach your destination. 

At each encounter, you'll roll five dice in an attempt to succeed against the perils you face. Each encounter will have a base chance for each individual die to succeed as well as a minimum number of successfull rolls that are required to succeed against the encounter. This base chance can be influenced by changes in your stamina as well as various items that you can pickup from succeeding against prior encounters. The results of passing or failing against an encounter can be both positive and/or negative. One of these negative effects is a loss of your health. Don't let your health drop to zero otherwise you'll lose leaving your cargo undeliverable. 

Upon finally reaching your cargo's final destination, you'll receive a numerical score based 1/5 on your final HP and 4/5 on your final cargo status. An associated letter grade is also given with ranging from D to S. You'll also get to pick a permanent upgrade as a reward for the experience your character has gained on their latest successful journey. 

You can keep completing deliveries to keep leveling up your character's stats to help you complete the longer more difficult deliveries and slowly work your way up to becoming the best porter around. 

## Build and Run 
To build and run Undeliverable Trajectory from the source code, first ensure that you have [Odin](https://odin-lang.org) installed on your computer. Then in your terminal within the root folder of the source code, run `odin run src` to build and run the game. Alternatively, you can navigate to the [latest release](https://github.com/HTTime39/Undeliverable-Trajectory/releases) on GitHub to download it. Once you've downloaded a release, you can run the game by running the executable within the release folder.

## Controls
The menus of the game use [WASD] or the arrow keys to navigate menu options. To select options within menus, press the [ENTER] key. On encounter screens, the space bar marks and unmarks items in your inventory for use before proceeding with an encounter. 

## Screenshots
### Title Screen
![alt](docs/img/title-screen.png)

### Delivery Menu
![alt](docs/img/delivery-menu.png)

### Map
![alt](docs/img/map.png)

### Encounter
![alt](docs/img/encounter.png)

### Encounter Success
![alt](docs/img/encounter-success.png)