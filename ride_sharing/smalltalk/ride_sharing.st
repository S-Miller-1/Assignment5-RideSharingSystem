| rideClass standardRideClass premiumRideClass driverClass riderClass ride1 ride2 ride3 rides driver rider |

"Remove old versions if they already exist"
#(PremiumRide StandardRide Driver Rider Ride) do: [ :className |
	(Smalltalk globals includesKey: className)
		ifTrue: [ (Smalltalk globals at: className) removeFromSystem ].
].

"Create Ride base class"
rideClass := (Object << #Ride
	slots: { #rideID . #pickupLocation . #dropoffLocation . #distance };
	package: 'RideSharingSystem') install.

rideClass compile: 'initializeWithID: anID pickup: pickup dropoff: dropoff miles: miles
	rideID := anID.
	pickupLocation := pickup.
	dropoffLocation := dropoff.
	distance := miles.
	^ self'
classified: 'initialization'.

rideClass compile: 'rideID
	^ rideID'
classified: 'accessing'.

rideClass compile: 'pickupLocation
	^ pickupLocation'
classified: 'accessing'.

rideClass compile: 'dropoffLocation
	^ dropoffLocation'
classified: 'accessing'.

rideClass compile: 'distance
	^ distance'
classified: 'accessing'.

rideClass compile: 'fare
	^ distance * 2.00'
classified: 'calculating'.

rideClass compile: 'rideDetails
	Transcript show: ''Ride ID: '', rideID asString; cr.
	Transcript show: ''Pickup Location: '', pickupLocation; cr.
	Transcript show: ''Dropoff Location: '', dropoffLocation; cr.
	Transcript show: ''Distance: '', distance asString, '' miles''; cr.
	Transcript show: ''Fare: $'', self fare asString; cr'
classified: 'printing'.


"Create StandardRide subclass"
standardRideClass := (rideClass << #StandardRide
	slots: { };
	package: 'RideSharingSystem') install.

standardRideClass compile: 'fare
	^ self distance * 2.00'
classified: 'calculating'.

standardRideClass compile: 'rideDetails
	Transcript show: ''--- Standard Ride ---''; cr.
	super rideDetails'
classified: 'printing'.


"Create PremiumRide subclass"
premiumRideClass := (rideClass << #PremiumRide
	slots: { };
	package: 'RideSharingSystem') install.

premiumRideClass compile: 'fare
	^ self distance * 3.50'
classified: 'calculating'.

premiumRideClass compile: 'rideDetails
	Transcript show: ''--- Premium Ride ---''; cr.
	super rideDetails'
classified: 'printing'.


"Create Driver class"
driverClass := (Object << #Driver
	slots: { #driverID . #name . #rating . #assignedRides };
	package: 'RideSharingSystem') install.

driverClass compile: 'initializeWithID: anID name: driverName rating: driverRating
	driverID := anID.
	name := driverName.
	rating := driverRating.
	assignedRides := OrderedCollection new.
	^ self'
classified: 'initialization'.

driverClass compile: 'addRide: aRide
	assignedRides add: aRide'
classified: 'adding'.

driverClass compile: 'getDriverInfo
	Transcript show: ''Driver ID: '', driverID asString; cr.
	Transcript show: ''Driver Name: '', name; cr.
	Transcript show: ''Rating: '', rating asString; cr.
	Transcript show: ''Completed Rides: '', assignedRides size asString; cr.
	assignedRides do: [ :ride |
		Transcript cr.
		ride rideDetails
	]'
classified: 'printing'.


"Create Rider class"
riderClass := (Object << #Rider
	slots: { #riderID . #name . #requestedRides };
	package: 'RideSharingSystem') install.

riderClass compile: 'initializeWithID: anID name: riderName
	riderID := anID.
	name := riderName.
	requestedRides := OrderedCollection new.
	^ self'
classified: 'initialization'.

riderClass compile: 'requestRide: aRide
	requestedRides add: aRide'
classified: 'adding'.

riderClass compile: 'viewRides
	Transcript show: ''Rider ID: '', riderID asString; cr.
	Transcript show: ''Rider Name: '', name; cr.
	Transcript show: ''Requested Rides: '', requestedRides size asString; cr.
	requestedRides do: [ :ride |
		Transcript cr.
		ride rideDetails
	]'
classified: 'printing'.


"Test the system"
Transcript clear.

ride1 := standardRideClass new
	initializeWithID: 101
	pickup: 'Pineville Hospital'
	dropoff: 'Downtown Pineville'
	miles: 5.5.

ride2 := premiumRideClass new
	initializeWithID: 102
	pickup: 'University of the Cumberlands'
	dropoff: 'Corbin'
	miles: 22.0.

ride3 := standardRideClass new
	initializeWithID: 103
	pickup: 'Walmart'
	dropoff: 'Bell County Courthouse'
	miles: 3.2.

rides := OrderedCollection new.
rides add: ride1.
rides add: ride2.
rides add: ride3.

Transcript show: 'RIDE SHARING SYSTEM'; cr.
Transcript show: '==================='; cr; cr.

Transcript show: 'Polymorphism Demonstration:'; cr.
Transcript show: 'Different ride types are stored in one Ride collection.'; cr.
Transcript show: 'The correct fare method is called automatically.'; cr; cr.

rides do: [ :eachRide |
	eachRide rideDetails.
	Transcript cr.
].

driver := driverClass new
	initializeWithID: 1
	name: 'Chazz Price'
	rating: 4.9.

driver addRide: ride1.
driver addRide: ride2.

rider := riderClass new
	initializeWithID: 201
	name: 'Shawn Miller'.

rider requestRide: ride1.
rider requestRide: ride3.

Transcript cr.
Transcript show: 'DRIVER INFORMATION'; cr.
Transcript show: '=================='; cr.
driver getDriverInfo.

Transcript cr.
Transcript show: 'RIDER INFORMATION'; cr.
Transcript show: '================='; cr.
rider viewRides.