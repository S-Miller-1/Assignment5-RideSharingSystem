#include <iostream>
#include <vector>
#include <memory>
#include <string>
#include <iomanip>

using namespace std;

// Base Ride class
class Ride {
private:
    int rideID;
    string pickupLocation;
    string dropoffLocation;
    double distance;

public:
    Ride(int id, string pickup, string dropoff, double miles) {
        rideID = id;
        pickupLocation = pickup;
        dropoffLocation = dropoff;
        distance = miles;
    }

    virtual ~Ride() {}

    int getRideID() const {
        return rideID;
    }

    string getPickupLocation() const {
        return pickupLocation;
    }

    string getDropoffLocation() const {
        return dropoffLocation;
    }

    double getDistance() const {
        return distance;
    }

    virtual double fare() const {
        return distance * 2.00;
    }

    virtual void rideDetails() const {
        cout << "Ride ID: " << rideID << endl;
        cout << "Pickup Location: " << pickupLocation << endl;
        cout << "Dropoff Location: " << dropoffLocation << endl;
        cout << "Distance: " << distance << " miles" << endl;
        cout << "Fare: $" << fixed << setprecision(2) << fare() << endl;
    }
};

// StandardRide subclass
class StandardRide : public Ride {
public:
    StandardRide(int id, string pickup, string dropoff, double miles)
        : Ride(id, pickup, dropoff, miles) {}

    double fare() const override {
        return getDistance() * 2.00;
    }

    void rideDetails() const override {
        cout << "--- Standard Ride ---" << endl;
        Ride::rideDetails();
    }
};

// PremiumRide subclass
class PremiumRide : public Ride {
public:
    PremiumRide(int id, string pickup, string dropoff, double miles)
        : Ride(id, pickup, dropoff, miles) {}

    double fare() const override {
        return getDistance() * 3.50;
    }

    void rideDetails() const override {
        cout << "--- Premium Ride ---" << endl;
        Ride::rideDetails();
    }
};

// Driver class
class Driver {
private:
    int driverID;
    string name;
    double rating;
    vector<shared_ptr<Ride>> assignedRides;

public:
    Driver(int id, string driverName, double driverRating) {
        driverID = id;
        name = driverName;
        rating = driverRating;
    }

    void addRide(shared_ptr<Ride> ride) {
        assignedRides.push_back(ride);
    }

    void getDriverInfo() const {
        cout << "Driver ID: " << driverID << endl;
        cout << "Driver Name: " << name << endl;
        cout << "Rating: " << rating << endl;
        cout << "Completed Rides: " << assignedRides.size() << endl;

        for (const auto& ride : assignedRides) {
            cout << endl;
            ride->rideDetails();
        }
    }
};

// Rider class
class Rider {
private:
    int riderID;
    string name;
    vector<shared_ptr<Ride>> requestedRides;

public:
    Rider(int id, string riderName) {
        riderID = id;
        name = riderName;
    }

    void requestRide(shared_ptr<Ride> ride) {
        requestedRides.push_back(ride);
    }

    void viewRides() const {
        cout << "Rider ID: " << riderID << endl;
        cout << "Rider Name: " << name << endl;
        cout << "Requested Rides: " << requestedRides.size() << endl;

        for (const auto& ride : requestedRides) {
            cout << endl;
            ride->rideDetails();
        }
    }
};

// Main program
int main() {
    shared_ptr<Ride> ride1 = make_shared<StandardRide>(
        101, "Pineville Hospital", "Downtown Pineville", 5.5
    );

    shared_ptr<Ride> ride2 = make_shared<PremiumRide>(
        102, "University of the Cumberlands", "Corbin", 22.0
    );

    shared_ptr<Ride> ride3 = make_shared<StandardRide>(
        103, "Walmart", "Bell County Courthouse", 3.2
    );

    vector<shared_ptr<Ride>> rides;
    rides.push_back(ride1);
    rides.push_back(ride2);
    rides.push_back(ride3);

    cout << "RIDE SHARING SYSTEM" << endl;
    cout << "===================" << endl;

    cout << endl << "Polymorphism Demonstration:" << endl;
    cout << "Different ride types are stored in one Ride list." << endl;
    cout << "The correct fare method is called automatically." << endl << endl;

    for (const auto& ride : rides) {
        ride->rideDetails();
        cout << endl;
    }

    Driver driver1(1, "Chazz Price", 4.9);
    driver1.addRide(ride1);
    driver1.addRide(ride2);

    Rider rider1(201, "Shawn Miller");
    rider1.requestRide(ride1);
    rider1.requestRide(ride3);

    cout << endl << "DRIVER INFORMATION" << endl;
    cout << "==================" << endl;
    driver1.getDriverInfo();

    cout << endl << "RIDER INFORMATION" << endl;
    cout << "=================" << endl;
    rider1.viewRides();

    return 0;
}