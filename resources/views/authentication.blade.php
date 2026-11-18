<x-layout :name="auth()->user()->customer->first_name" :count="$count">
    <x-modal :cartitem="$cartItem" :total="$total"/>

    <div class="row mb-3">
        <div class="col-md-12">   
            
            <div>
                @if (!auth()->user()->google2fa_enabled)
                <button class="btn btn-dark float-start mt-4 mx-5" id="2fa"><a href="/2fa/setup" style="color:white;text-decoration:none">Setup 2FA </a></button>
                @endif
            </div>
        </div>
    </div>
</x-layout>



