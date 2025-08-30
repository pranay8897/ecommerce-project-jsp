<!-- Navbar -->
<style>
.navbar {
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
        }

        .navbar-brand {
            font-weight: 600;
            font-size: 1.5rem;
        }

        .nav-link {
            transition: color 0.3s ease, background-color 0.3s ease;
        }

        .nav-link:hover {
            color: #0d6efd;
            background-color: rgba(13, 110, 253, 0.1);
            border-radius: 0.25rem;
        }

        .dropdown-menu {
            box-shadow: 0 0.5rem 1rem rgba(0, 0, 0, 0.15);
            animation: fadeIn 0.3s ease-in-out;
        }
</style>
<nav class="navbar navbar-expand-lg navbar-dark bg-dark py-3">
    <div class="container">
        <a class="navbar-brand" href="#">E-Shop</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse"
                data-bs-target="#navbarNavDropdown" aria-controls="navbarNavDropdown" aria-expanded="false"
                aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbarNavDropdown">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item mx-1">
                    <a class="nav-link active" aria-current="page" href="Index.jsp">Home</a>
                </li>
                <li class="nav-item mx-1">
                    <a class="nav-link" href="about.jsp">About</a>
                </li>
                <li class="nav-item mx-1">
                    <a class="nav-link" href="contact.jsp">Contact</a>
                </li>
                <li class="nav-item dropdown mx-1">
                    <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown"
                       aria-expanded="false">
                        Login
                    </a>
                    <ul class="dropdown-menu dropdown-menu-end">
                        <li><a class="dropdown-item" href="AdminLogin.jsp">Admin Login</a></li>
                        <li><a class="dropdown-item" href="EmployeeLogin.jsp">Employee Login</a></li>
                        <li><a class="dropdown-item" href="CustomerLogin.jsp">Customer Login</a></li>
                    </ul>
                </li>
                <li>
                	<a href="/EcommerceWebsite/view/admin/showCart.jsp" class="btn btn-outline-light position-relative">
                        <i class="fas fa-shopping-cart"></i>
                        <span class="position-absolute top-0 start-100 translate-middle badge rounded-pill bg-danger">
                            3
                        </span>
                    </a>
                </li>
            </ul>
        </div>
    </div>
</nav>