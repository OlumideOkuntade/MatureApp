@extends('layout')

@section('nav_sec')
  <div style="margin-right:100px;" class="d-flex gap-4" role="search" >
    <a href="#"><i class="fa-solid fa-magnifying-glass"></i></a>
    <a href="#"><i class="fa-solid fa-heart"></i></a>
  </div>
@endsection

@section('brand_name')
  <a class="navbar-brand fw-bold me-auto fs-3 fst-italic" href="/">Maturefashion</a>
@endsection

@section('content')
<div class="row"  style="margin-top:100px;">
  <div class="col-md-4 mb-5 offset-4 ">
    @if(session()->has('success'))
        <p class="bg-success text-light fs-5 mt-5">{{session('success')}}</p>
    @endif
    <div class="login"">
      <h6 class="fs-5">Login</h6>
      <form action="/login/store" method="post" class="mt-4">
        @csrf
        <x-input name='email' type='email' label='Enter your'/>
        <x-input name='password' type='password' label='Enter your'/>
        <button class="btn btn-dark col-6 round-5 col-12 mb-4"name="login">Login</button>
      </form>
    </div>
    <div class="mt-5 mb-5" >
      <h6>Don't have an account?</h6>
      <button class="btn btn-dark col-12 round-5 "><a style="color:white;text-decoration:none;" href="{{route("register")}}">Create account</a></button>
    </div>
  </div>
</div>
@endsection

       
