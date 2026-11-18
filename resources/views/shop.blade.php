<x-layout :name="auth()->user()->customer->first_name" :count="$count">
    <x-modal :cartitem="$cartItem" :total="$total"/>

    <div class="container-fluid py-4">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h3 class="fw-bold mb-0">New Arrivals</h3>
            <span class="text-muted">{{ $products->count() }} items</span>
        </div>

        <div class="row g-4">
            @foreach($products as $product)
                <div class="col-12 col-sm-6 col-lg-4 col-xl-3">
                    <div class="card product-card h-100 border-0 shadow-sm">
                        <img src="{{ $product->getFirstMediaUrl('default') }}"
                             class="card-img-top product-img"
                             alt="{{ $product->name }}">

                        <div class="card-body d-flex flex-column">
                            <h6 class="fw-bold text-truncate mb-3" title="{{ $product->name }}">
                                {{ $product->name }}
                            </h6>

                            <div class="d-flex justify-content-between align-items-center mt-auto">
                                <span class="fs-5 fw-bold">{{ '₦' . number_format($product->price) }}</span>
                                <a href="{{ route('product.purchase', ['product' => $product->id]) }}"
                                   class="btn btn-success btn-sm px-3">
                                    Quick Buy
                                </a>
                            </div>
                        </div>
                    </div>
                </div>
            @endforeach
        </div>
    </div>
    
</x-layout>



