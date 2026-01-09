📋 Todomate – Flutter To-Do Application

A simple and clean To-Do List application built with Flutter, following Clean Architecture, now using Bloc/Cubit for state management and Supabase as the backend.

Features

List all To-Dos

Add a new To-Do

View To-Do details

Real-time UI updates using Bloc/Cubit

Supabase backend integration

UI replicated from Figma design

Tech Stack

Flutter

Bloc / Cubit – State management & reactive UI

Supabase – Backend (PostgreSQL)

Cached Network Image – Image caching

Clean Architecture – Scalable project structure

Project Architecture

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
├── cubit/               # <-- Bloc/Cubit folder for state management
│   ├── todo_cubit.dart
│   ├── todo_state.dart
│   ├── addtask_cubit.dart
│   └── addtask_state.dart
│
└── presentation/
    ├── screens/
    │   ├── onboarding/
    │   ├── dashboard/
    │   ├── addtask/
    │   └── tododetails/
    └── widgets/

Supabase Database Schema

Table: todos

Column Name	Type	Description
id	text	Primary Key
title	text	Task title
description	text	Task description
iscompleted	boolean	Task status
startdate	timestamp	Start date
enddate	timestamp	End date

Column names are lowercase and mapped correctly in the data model.

Supabase Setup

Create a project on Supabase.

Create a todos table with the schema above.

Copy your Project URL and Anon Public Key.

Initialize Supabase in main.dart.

Getting Started
Prerequisites

Flutter SDK

Supabase account

Run the app
flutter pub get
flutter run

State Management

Bloc / Cubit is used for:

Reactive state

Managing async tasks

UI updates for Dashboard and Add Task screens

Example Usage
BlocProvider(
  create: (context) => TodoCubit(
    getTodosUseCase: getTodosUseCase,
    addTodoUseCase: addTodoUseCase,
  ),
);

Validation

Basic validation is implemented:

Task title is required

Description is required

End date cannot be before start date

UI Reference

UI design replicated from Figma:

Figma Design

Notes

Edit/Delete features were intentionally excluded as they were not required.

Focus was placed on:

Architecture

Backend integration

State management with Bloc/Cubit

Code readability