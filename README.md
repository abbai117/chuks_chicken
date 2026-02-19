# Chuks Kitchen Backend (Ruby on Rails API)

This project is a backend implementation for **Chuks Kitchen**, a digital food ordering and customer management system.  
It was built as part of the Trueminds Internship Deliverable using:

- Ruby 3.2.2  
- Rails 8.1.2  
- PostgreSQL  
- WSL Ubuntu environment  

The system allows customers to sign up, verify accounts, browse meals, manage carts, and place orders.


## 📌 Features Implemented

### **User Module**
- User signup using email or phone
- OTP-based verification (simulated)
- Duplicate prevention

### **Menu/Food Module**
- Admin creates food items
- Users fetch available menu items

### **Cart Module**
- Add meals to cart
- View cart
- Clear cart

### **Order Module**
- Create order from cart
- Validate availability
- Generate order items
- Return order details
- Order status lifecycle framework

---

## 📁 Project Structure
app/
controllers/
users_controller.rb
foods_controller.rb
carts_controller.rb
orders_controller.rb
models/
user.rb
food.rb
cart.rb
cart_item.rb
order.rb
order_item.rb
config/
db/

# Getting Started

Follow these steps to run the project locally using **WSL Ubuntu**, Ruby, and PostgreSQL.

## 🔧 **Prerequisites**
Ensure you have:

- Ruby **3.2.2**
- Rails
- PostgreSQL
- Git
- WSL Ubuntu (running)

Check versions:

```bash
ruby -v
rails -v
psql --version

## Installation**
-- clon the repository
-- cd into the repo
-- install dependencies with 
    bundle install
--Open config/database.yml and update with your PostgreSQL username/passwor
--Create and migrate database
    rails db:create
    rails db:migrate
-- start server with
    rails s
 ## User Authentication
 -- POST /signup 
 body
 {
  "email": "johndoe@example.com",
  "referral_code": "ABC123"
}

-- POST /verify
body 
{
  "email": "test@example.com",
  "otp": "1234"
}


## Food/Menu
--fetch all foods
    GET /foods
--Create food item (admin simulation)
POST /foods
json 
{
  "food": {
    "name": "Jollof Rice",
    "description": "Spicy rice",
    "price": 2500,
    "available": true
  }


## Cart
--Add to cart
Post /cart
json
{
  "user_id": 1,
  "food_id": 1
}

--view cart
Get //cart?user_id=1

-- Clear cart
DELETE /cart/clear?user_id=1

##Orders
-- Create Orders
POST /orders?user_id=1

-- View Orders 
GET /orders/:id?user_id=1


##Flow Diagram
This project includes backend flow diagrams for:

--User Signup & Verification Flow

--Menu Browsing Flow

--Cart Flow

--Order Creation Flow

--Order Status Lifecycle


## 📊 Flow Diagrams

All system flow diagrams (Signup Flow, Menu Flow, Cart Flow, Order Flow, and Order Status Flow) are included in the project under:

/diagram
This file contains the complete backend flow diagram exported from diagrams.net.

