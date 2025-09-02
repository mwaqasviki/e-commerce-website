# Gym Equipment E-Commerce Platform

A comprehensive web-based e-commerce solution for gym equipment sales and management, built with ASP.NET Web Forms and SQL Server.

## Overview

This platform provides a complete online shopping experience for gym equipment, featuring a customer-facing storefront and a powerful administrative backend. The system handles product browsing, shopping cart management, order processing, and comprehensive admin controls for inventory and user management.

## Features

### Customer Features
- **Product Browsing**: Browse gym equipment by categories with detailed product information
- **Shopping Cart**: Add, update, and remove items with persistent cart functionality
- **User Authentication**: Secure registration and login system for customers
- **Order Management**: Streamlined checkout process with order tracking
- **Responsive Design**: Mobile-friendly interface using Bootstrap 5

### Administrative Features
- **Dashboard**: Overview of system statistics and recent activities
- **Product Management**: Add, edit, view, and delete products with image uploads
- **Category Management**: Organize products into categories for better navigation
- **Admin User Management**: Create and manage administrative accounts
- **Secure Admin Portal**: Separate authentication system for administrators

## Technical Specifications

### Requirements
- **Framework**: .NET Framework 4.7.2
- **IDE**: Visual Studio 2017 or later
- **Database**: SQL Server 2016 or later
- **Web Server**: IIS Express (development) / IIS (production)
- **Browser**: Modern browsers with JavaScript enabled

### Technology Stack
- **Backend**: ASP.NET Web Forms (C#)
- **Database ORM**: Entity Framework 6.2.0 (Database-First)
- **Frontend**: HTML5, CSS3, JavaScript
- **UI Framework**: Bootstrap 5.0.2
- **JavaScript Library**: jQuery 3.6.0
- **Icons**: Font Awesome 5.15.3

## Installation

### 1. Database Setup
1. Create a new database named `gymequipment` in SQL Server
2. Execute the database schema script (ensure all tables and stored procedures are created)
3. Update the connection string in `Web.config` with your SQL Server details

### 2. Application Setup
1. Clone or download the project to your local machine
2. Open the solution file (`GYM_EQUIPMENT_16.sln`) in Visual Studio
3. Restore NuGet packages:
   - Right-click on the solution in Solution Explorer
   - Select "Restore NuGet Packages"
4. Build the solution:
   - Press `Ctrl+Shift+B` or
   - Go to Build menu → Build Solution

### 3. Configuration
Update the connection string in `Web.config`:
```xml
<connectionStrings>
  <add name="gymequipmentEntities" 
       connectionString="metadata=res://*/Model1.csdl|res://*/Model1.ssdl|res://*/Model1.msl;
       provider=System.Data.SqlClient;
       provider connection string=&quot;data source=YOUR_SERVER;
       initial catalog=gymequipment;
       user id=YOUR_USERNAME;
       password=YOUR_PASSWORD;
       MultipleActiveResultSets=True;
       App=EntityFramework&quot;" 
       providerName="System.Data.EntityClient" />
</connectionStrings>
```

### 4. Running the Application
1. Set `index.aspx` as the start page
2. Press `F5` to run with debugging or `Ctrl+F5` to run without debugging
3. The application will launch in your default browser

## Project Structure

```
GYM_EQUIPMENT_16/
├── css/                    # Stylesheets
│   ├── main.css           # Main styles
│   ├── style.css          # General styles
│   └── dashboardstyle.css # Admin dashboard styles
├── js/                     # JavaScript files
│   ├── jquery-3.6.0.js    # jQuery library
│   └── script.js          # Custom scripts
├── images/                 # Static images
├── files/                  # Uploaded product images
├── bootstrap-5.0.2-dist/   # Bootstrap framework
├── *.aspx                  # Web Forms pages
├── *.aspx.cs              # Code-behind files
├── admin.Master           # Admin layout template
├── user.Master            # User layout template
├── Model1.edmx            # Entity Framework model
├── Web.config             # Application configuration
└── packages.config        # NuGet packages
```

## Database Schema

### Core Tables
- **tbladmin**: Administrative users
- **tbluser**: Customer accounts
- **tblproduct**: Product catalog
- **tblcategory**: Product categories
- **tblcart**: Shopping cart sessions
- **tblcartitem**: Cart item details
- **tblordermain**: Order headers
- **tblorderdetail**: Order line items

### Stored Procedures
- User authentication procedures
- Product and category CRUD operations
- Cart management procedures
- Order processing procedures

## Usage Guide

### For Customers
1. Navigate to the home page to browse products
2. Create an account or login to access cart features
3. Add products to cart and proceed to checkout
4. Track your orders through your account

### For Administrators
1. Access admin panel via `/adminlogin.aspx`
2. Use admin credentials to login
3. Manage products, categories, and users through the dashboard
4. Upload product images and maintain inventory

## Security Considerations

- Passwords should be hashed before storage (implement if not already done)
- SQL injection prevention through parameterized queries
- Session timeout configuration for security
- HTTPS recommended for production deployment
- Regular security updates for all dependencies

## Troubleshooting

### Common Issues

**Database Connection Errors**
- Verify SQL Server is running
- Check connection string accuracy
- Ensure database exists and user has permissions

**Build Errors**
- Restore NuGet packages
- Check .NET Framework 4.7.2 is installed
- Verify all project references are intact

**Runtime Errors**
- Check IIS Express is properly configured
- Verify all required folders exist (especially `/files/` for uploads)
- Review application logs for detailed error messages

## Maintenance

### Regular Tasks
- Database backups
- Clear old session data
- Archive completed orders
- Update product images and descriptions
- Monitor disk space for uploaded files

### Performance Optimization
- Implement caching for frequently accessed data
- Optimize database queries and indexes
- Minimize page load times
- Use CDN for static resources in production

## Contributing

When contributing to this project:
1. Follow existing code conventions
2. Test all changes thoroughly
3. Update documentation as needed
4. Ensure backward compatibility
5. Submit clear commit messages

## License

This project is proprietary software. All rights reserved.

## Support

For technical support or questions about this application, please contact the development team.