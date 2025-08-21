<!doctype html>
<html lang="en">

<head>
  <title>Sistem Pemilihan Guru Terbaik</title>
  <meta content="width=device-width, initial-scale=1.0, user-scalable=no, minimum-scale=1.0, maximum-scale=1.0" name="viewport" />
  <meta content="Falih" name="author" />
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@100;200;300;400;500;700&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="datatables/dataTables.bootstrap.css" />
  <link rel="stylesheet" href="styles.css">
  <script src="js/jquery-1.11.2.min.js"></script>
  <script src="bootstrap/js/bootstrap.js"></script>
  <script src="datatables/jquery.dataTables.js"></script>
  <script src="datatables/dataTables.bootstrap.js"></script>
</head>

<body>

  <div class="content">
    <div class="container">
      <div class="row">
        <div class="col-md-6 order-md-2">
          <img src="images/login-form.svg" alt="Image" class="img-fluid">
        </div>
        <div class="col-md-6 contents">
          <div class="row justify-content-center">
            <div class="col-md-8">
              <div class="mb-4">
                <h3>Sign In</h3>
                <p class="mb-4">Sistem Pendukung Keputusan Pemilihan Guru Terbaik Menggunakan Metode Topsis Pada SMAN 8 Depok.</p>
              </div>
              <form action="check-login.php" method="post">
                <div class="form-group first">
                  <!-- <label for="username">Username</label> -->
                  <input type="text" placeholder="Username" class="form-control" name="username" id="username">
                </div>
                <div class="form-group last mb-4">
                  <!-- <label for="password">Password</label> -->
                  <input type="password" placeholder="Password" class="form-control" name="password" id="password">
                </div>
                <input type="submit" value="Log In" class="btn text-white btn-block btn-primary">
              </form>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</body>