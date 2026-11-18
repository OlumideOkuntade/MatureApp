<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" type="text/css" href="../bootstrap/css/bootstrap.css">
    <link rel="stylesheet" type="text/css" href="../fontawesome/css/all.min.css">
    <link rel="stylesheet" href="../admincss/style.css">
    <title>MaturedfashionStores</title>
    
</head>
<body>
  <div class="container-fluid">
    <div class="row">
      <div class="col-md-4 offset-4 mt-5 register">
        @if (session('success'))
          <p class="text-light bg-success fs-5 mt-5">{{session("success")}}</p>
        @endif
        <h6 class="fs-5 mt-5">Administrative login</h6>
        
        <form action="/admin/login" method="post">
          @csrf
          <x-input name='email' type='email' label='Enter your' />
          <x-input name='password' type='password' label='Enter your'/>
          <button class="btn btn-dark col-12 round-5 mb-2">Login</button>
        </form> 
      </div>
    </div> 
  </div>
</body>

  









