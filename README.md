# The Bird Game

## Project Overview

The Bird Game is a 2D side-scrolling game inspired by Flappy Bird, implemented as a final project for an introductory computer science course. The game features a bird that the player controls by flapping to navigate through gaps in scrolling pipe obstacles. The objective is to achieve the highest score possible by passing through as many pipe pairs as possible without colliding with them or the ground.

The project demonstrates fundamental game development concepts including physics simulation, collision detection, state management, and audio integration within a simple, engaging gameplay loop.

## Features

- **Title Screen**: Displays the game name and instructions to start
- **Countdown Phase**: 5-second countdown before gameplay begins
- **Core Gameplay**: Bird controlled via spacebar with gravity physics
- **Obstacle System**: Randomly positioned pipe pairs that scroll from right to left
- **Scoring System**: Points awarded for successfully passing through pipe gaps
- **Collision Detection**: Game ends on contact with pipes or ground
- **Game Over Screen**: Displays final score with option to restart
- **Audio Effects**: Sound effects for flapping, scoring, and collisions
- **Background Music**: Looping soundtrack during gameplay
- **Visual Effects**: Scrolling background and ground for parallax effect
- **Responsive Scaling**: Virtual resolution system for consistent display across different window sizes

## Tech Stack

- **Language**: Lua 5.1+
- **Framework**: LÖVE (Love2D) 11.x
- **Libraries**:
  - push.lua - Screen scaling and virtual resolution management
  - class.lua - Object-oriented programming support
- **Assets**: Custom graphics (PNG images), audio (WAV/MP3), and font (TTF)

## Project Architecture

The game follows a state machine pattern with four distinct states managed by a `MachineState` class:

1. **TitleScreenState**: Handles the initial menu and game start trigger
2. **CountdownState**: Manages the pre-game countdown timer
3. **PlayState**: Contains the main gameplay logic including bird physics, pipe spawning, collision detection, and scoring
4. **GameOverState**: Displays the final score and handles restart functionality

### Data Flow
- **Initialization**: Game loads assets, sets up virtual resolution, and initializes the state machine
- **Game Loop**: Each frame updates the current state (physics, input, collisions) and renders graphics
- **State Transitions**: User input or game events trigger state changes (e.g., collision → game over)
- **Rendering Pipeline**: Background → current state content → ground, all scaled through virtual resolution

### Key Components
- **Bird**: Physics-based entity with gravity and flap mechanics
- **Pipe System**: Pairs of upper and lower pipes with random gap positioning
- **Collision System**: AABB (Axis-Aligned Bounding Box) collision detection
- **Audio Manager**: Pre-loaded sound sources with playback triggers

## Setup & Installation

### Prerequisites
- LÖVE framework (version 11.x recommended)
- Operating system with graphics and audio support

### Installation Steps
1. Download and install LÖVE from the official website: https://love2d.org/
2. Clone or download this repository
3. Ensure all asset files are present in the `Graphics/` directory

### Running the Game
1. Open a terminal/command prompt
2. Navigate to the project directory
3. Run the following command:
   ```
   love .
   ```
4. Alternatively, drag the project folder onto the LÖVE executable

## Usage

- **Start Game**: Press Enter on the title screen
- **Control Bird**: Press Spacebar to flap and make the bird ascend
- **Objective**: Navigate through pipe gaps to increase score
- **Game Over**: Colliding with pipes or ground ends the game
- **Restart**: Press Enter on the game over screen to play again
- **Exit**: Press Escape at any time to quit

## Key Learnings / Concepts Demonstrated

- **Game Development Fundamentals**: Game loops, frame-based updates, and rendering
- **Physics Simulation**: Basic gravity and velocity mechanics
- **State Management**: Finite state machine implementation for game flow control
- **Object-Oriented Programming**: Class-based architecture in Lua
- **Collision Detection**: Geometric intersection algorithms
- **Asset Management**: Loading and using graphics, audio, and font resources
- **Virtual Resolution**: Maintaining consistent gameplay across different display sizes
- **Event-Driven Programming**: Input handling and state transitions based on user actions

## Future Improvements

- Add high score persistence using file I/O
- Implement multiple difficulty levels with varying pipe gaps and speeds
- Include particle effects for enhanced visual feedback
- Add mobile touch controls for broader platform support