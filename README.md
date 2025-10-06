# MapLight Rails Take Home Exercise

Hi there, and thank you for your interest in working with us here at MapLight. This repository is a starting point for a take-home exercise to assess your Ruby and Ruby on Rails skills.

## What we’re looking for

We ask that you build a Rails application that retrieves forecast data for an address and displays that data to the user. We’ve attempted to structure this exercise to balance your time commitment while giving us something to look at and discuss.

Feel free to ask any questions you might have before you start; we’ll do our best to help fill in any blanks. We want to run and see your work, so please provide instructions for running the project.

## Requirements

* [x] Must be done in Ruby on Rails.
* [x] Accept an address and/or zipcode as input.
* [x] Retrieve forecast data for the given input. This should include, at minimum, the current temperature (Bonus points - Retrieve high/low and/or extended forecast).
* [x] Display the requested forecast details to the user.
* [x] Cache the forecast details for 30 minutes for all subsequent requests by input. Display an indicator if the result is pulled from the cache.

## Assumptions

* This project is open to interpretation.
* Functionality is a priority over form.
* If you get stuck, complete as much as you can.

## Retrieving forecast data

There are several APIs you can use. We’ve used [OpenWeather](https://openweathermap.org/api) (free) and [AccuWeather](https://developer.accuweather.com) (paid with a free plan) in the past.


## How to Run The code

- Clone the repository
- Run ``bundle install``
- Then setup the database with: ``bin/rails db:setup``
- Run migrations to create the databases ``bin/rails db:migrate``
* Note: even if the migrations or database are not being used, those are required to run rails
* Note: You will need the *master.key* in order to fetch correctly the api
- last run: ``bin/dev``
