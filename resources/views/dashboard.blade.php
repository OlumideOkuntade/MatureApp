<x-layout :name="auth()->user()->customer->first_name" :count="$count">
    <x-modal :cartitem="$cartItem" :total="$total"/>

    <div class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2 mb-3 border-bottom">
        <h3 class="h2">Dashboard</h3>
    </div>
   
</x-layout>



