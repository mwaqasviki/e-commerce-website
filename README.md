# Gym Equipment E-Commerce Platform

A comprehensive web-based e-commerce solution for gym equipment sales and management, built with ASP.NET Web Forms, SQL Server, and Bootstrap.

## Table of Contents

- [Overview](#overview)
- [Features](#features)
- [Technical Specifications](#technical-specifications)
- [Installation](#installation)
- [Project Structure](#project-structure)
- [Database Schema](#database-schema)
- [Usage Guide](#usage-guide)
- [Security](#security)
- [Deployment](#deployment)
- [Testing](#testing)
- [Maintenance](#maintenance)
- [Troubleshooting](#troubleshooting)

## Overview

This platform provides a complete online shopping experience for gym equipment, featuring a customer-facing storefront and a powerful administrative backend. The system handles product browsing, shopping cart management, order processing, and comprehensive admin controls for inventory and user management.

### Key Highlights
- Full-featured e-commerce with complete shopping cart and checkout system
- Dual portal architecture with separate customer and admin interfaces
- Database-driven using Entity Framework with SQL Server backend
- Responsive design with mobile-friendly Bootstrap UI
- Secure authentication with separate login systems for customers and admins
- Real-time inventory tracking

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

### Prerequisites

| Component | Requirement |
|-----------|-------------|
| **Framework** | .NET Framework 4.7.2 or higher |
| **IDE** | Visual Studio 2017 or later |
| **Database** | SQL Server 2016 or later |
| **Web Server** | IIS Express (development) / IIS (production) |
| **Browser** | Chrome, Firefox, Safari, Edge (latest versions) |

### Technology Stack

| Layer | Technology | Version |
|-------|------------|----------|
| **Backend** | ASP.NET Web Forms (C#) | .NET 4.7.2 |
| **Database ORM** | Entity Framework | 6.2.0 |
| **Frontend** | HTML5, CSS3, JavaScript | - |
| **UI Framework** | Bootstrap | 5.0.2 |
| **JavaScript Library** | jQuery | 3.6.0 |
| **Icons** | Font Awesome | 5.15.3 |
| **Package Manager** | NuGet | Latest |

## Installation

### Step 1: Database Setup

```sql
-- Create database
CREATE DATABASE gymequipment;
GO

-- Switch to the new database
USE gymequipment;
GO
```

1. Create a new database named `gymequipment` in SQL Server
2. Execute the database schema script (ensure all tables and stored procedures are created)
3. Update the connection string in `Web.config` with your SQL Server details

### Step 2: Application Setup

```bash
# Restore NuGet packages
nuget restore

# Build the project
msbuild GYM_EQUIPMENT_16.csproj
```

**Visual Studio Method:**
1. Open the solution file (`GYM_EQUIPMENT_16.sln`) in Visual Studio
2. Restore NuGet packages:
   - Right-click on the solution in Solution Explorer
   - Select "Restore NuGet Packages"
3. Build the solution:
   - Press `Ctrl+Shift+B` or
   - Go to Build menu → Build Solution

### Step 3: Configuration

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

### Step 4: Running the Application

**Development Server:**
1. Set `index.aspx` as the start page
2. Press `F5` to run with debugging or `Ctrl+F5` to run without debugging
3. The application will launch in your default browser at `https://localhost:44315/`

**Command Line:**
```bash
# Using IIS Express
iisexpress /path:C:\path\to\project /port:44315 /clr:v4.0
```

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

| Table Name | Description |
|------------|-------------|
| `tbladmin` | Administrative users and credentials |
| `tbluser` | Customer accounts and profiles |
| `tblproduct` | Product catalog with details |
| `tblcategory` | Product categories for organization |
| `tblcart` | Shopping cart sessions |
| `tblcartitem` | Individual cart item details |
| `tblordermain` | Order headers with customer info |
| `tblorderdetail` | Order line items and quantities |

### Stored Procedures

| Procedure | Purpose |
|-----------|----------|
| `doadminlogin` | Admin authentication |
| `dologin` | Customer authentication |
| `getproducts` | Retrieve product listings |
| `getcategories` | Retrieve category listings |
| `getcartitems` | Retrieve cart contents |
| `deleteproduct` | Remove product from catalog |
| `deletecategory` | Remove category |
| `deleteadmin` | Remove admin user |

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

## Security

### Security Features
- **Password Protection**: Implement password hashing (BCrypt/PBKDF2 recommended)
- **SQL Injection Prevention**: Parameterized queries via Entity Framework
- **Session Management**: Configurable timeout settings
- **HTTPS Enforcement**: SSL/TLS for production environments
- **Input Validation**: Server-side validation for all user inputs

### Best Practices
- Regular security audits
- Dependency updates and patches
- Principle of least privilege for database access
- XSS protection through output encoding
- CSRF token implementation for forms

## Deployment

### Production Deployment

1. **Pre-deployment Checklist**
   - Update connection strings
   - Enable custom error pages
   - Configure SSL certificate
   - Set compilation debug="false"
   - Enable output caching

2. **IIS Configuration**
   ```xml
   <system.web>
     <compilation debug="false" targetFramework="4.7.2" />
     <customErrors mode="On" defaultRedirect="~/error.aspx" />
     <httpRuntime maxRequestLength="10240" executionTimeout="3600" />
   </system.web>
   ```

3. **Deploy to IIS**
   - Install IIS and ASP.NET features
   - Create application pool (.NET 4.0)
   - Configure website binding
   - Set appropriate permissions

## Testing

### Testing Strategy

1. **Unit Testing**
   - Business logic layer tests
   - Data access layer tests
   - Utility function tests

2. **Integration Testing**
   - Database connectivity
   - Authentication flow
   - Shopping cart workflow

3. **UI Testing**
   - Cross-browser compatibility
   - Responsive design validation
   - Form validation testing

## Maintenance

### Regular Tasks
- Database backups (daily/weekly)
- Clear expired session data
- Archive old orders (monthly)
- Update product catalog
- Monitor application logs
- Review security patches

### Performance Optimization
- Enable SQL query caching
- Implement output caching for static content
- Optimize images and media files
- Use CDN for static resources
- Database index optimization
- Connection pool tuning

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

**File Upload Issues**
- Ensure `/files/` directory exists and has write permissions
- Check maxRequestLength configuration in Web.config
- Verify file extensions are allowed

**Session Timeout**
- Adjust session timeout value in Web.config
- Check if session state is enabled
- Ensure cookies are enabled in browser

---

**Gym Equipment E-Commerce Platform** - Built with ASP.NET Web Forms
