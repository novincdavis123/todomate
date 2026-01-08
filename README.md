📋 Todomate – Flutter To-Do Application

A simple and clean To-Do List application built with Flutter, following Clean Architecture, using GetX for state management and Supabase as the backend.

## Features

1. List all To-Dos

2. Add a new To-Do

3. View To-Do details

4. Real-time UI updates using GetX

5. Supabase backend integration

6. UI replicated from Figma design

7. Tech Stack

## Flutter

GetX – State Management & Navigation

Supabase – Backend (PostgreSQL)

Cached Network Image – Image caching

Clean Architecture – Scalable project structure

## Project Architecture

The project follows Clean Architecture principles:

lib/
│
├── core/
│   ├── constants/
│   ├── themes/
│   └── utils/
│
├── data/
│   ├── datasources/
│   ├── models/
│   └── repositories/
│
├── domain/
│   ├── entities/
│   └── usecases/
│
└── presentation/
    ├── controllers/
    ├── screens/
    │   ├── onboarding/
    │   ├── dashboard/
    │   ├── addtask/
    │   └── tododetails/
    └── widgets/

🗄 Supabase Database Schema

Table: todos

Column Name	Type	Description
id	text	Primary Key
title	text	Task title
description	text	Task description
iscompleted	boolean	Task status
startdate	timestamp	Start date
enddate	timestamp	End date

### Column names are lowercase and mapped correctly in the data model.

### Supabase Setup

Create a project on Supabase

Create a todos table with the schema above

Copy Project URL and Anon Public Key

Initialize Supabase in main.dart:

## Getting Started
Prerequisites

Flutter SDK

Supabase account

Run the app
flutter pub get
flutter run

## State Management

GetX is used for:

Reactive state (RxList, RxBool)

Controller lifecycle

Navigation

Example:

var todos = <TodoModel>[].obs;

🧪 Validation

Basic validation is implemented:

Task title required

Description required

End date cannot be before start date

 UI Reference

UI design replicated from Figma:

 Figma Design

📌 Notes

Edit/Delete features were intentionally excluded as they were not required by the task.

Focus was placed on:

Architecture

Backend integration

State management

Code readability