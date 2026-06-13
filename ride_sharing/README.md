# Assignment 5: Class-Based Ride Sharing System

**Student:** Shawn Miller
**Course:** MSCS-632-A01 Advanced Programming Languages
**Term:** 2026 Summer - First Bi-term
**Assignment:** Assignment 5: Developing a Class-Based Ride Sharing System

## Project Overview

This project implements a class-based Ride Sharing System in two programming languages: **C++** and **Smalltalk**. The purpose of the assignment is to demonstrate core object-oriented programming principles, including **encapsulation**, **inheritance**, and **polymorphism**.

The system includes a base `Ride` class, two ride subclasses, a `Driver` class, and a `Rider` class. The program creates different ride types, calculates fares, assigns rides to a driver, and allows a rider to view requested rides.

## Files Included

```text
Assignment5-RideSharingSystem
│
├── cpp
│   └── ride_sharing.cpp
│
├── smalltalk
│   └── ride_sharing.st
│
└── README.md
```

## C++ Implementation

The C++ version uses classes, private data members, inheritance, virtual methods, and method overriding.

### Main Classes

* `Ride`
* `StandardRide`
* `PremiumRide`
* `Driver`
* `Rider`

### How to Run the C++ Program

Compile the program:

```bash
g++ ride_sharing.cpp -o ride_sharing
```

Run the program:

```bash
./ride_sharing
```

On Windows PowerShell:

```powershell
.\ride_sharing.exe
```

## Smalltalk Implementation

The Smalltalk version was created and tested in Pharo. It uses classes, instance variables, message sending, inheritance, and overridden methods.

### Main Classes

* `Ride`
* `StandardRide`
* `PremiumRide`
* `Driver`
* `Rider`

### How to Run the Smalltalk Program

1. Open Pharo.
2. Open a Playground.
3. Paste the code from `smalltalk/ride_sharing.st`.
4. Select all the code.
5. Choose **Do it**.
6. Open the Transcript to view the output.

## Object-Oriented Programming Principles Demonstrated

### Encapsulation

Encapsulation is demonstrated by keeping ride, driver, and rider data inside classes. In C++, fields such as `rideID`, `pickupLocation`, `dropoffLocation`, `distance`, and `assignedRides` are private and accessed through class methods. In Smalltalk, object data is stored in instance variables and accessed through methods.

### Inheritance

Inheritance is demonstrated through the ride class hierarchy. `StandardRide` and `PremiumRide` inherit from the base `Ride` class. This allows both subclasses to reuse common ride information while also providing their own fare calculations.

### Polymorphism

Polymorphism is demonstrated by storing different ride types in the same ride collection and calling the same method on each object. Both `StandardRide` and `PremiumRide` override the fare method, so the correct fare calculation is used depending on the actual ride type.

## Sample System Behavior

The program demonstrates:

* Creating standard and premium rides
* Calculating different fares based on ride type
* Displaying ride details
* Assigning rides to a driver
* Requesting rides for a rider
* Viewing driver and rider ride history
* Demonstrating polymorphism through a shared ride collection

## Author

Shawn Miller
