<?php

namespace App\Controller;

use App\Storage\CartSessionStorage;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Annotation\Route;

class CardController extends AbstractController
{
    #[Route('/cart', name: 'app_cart')]
    public function index(CartSessionStorage $cartSessionStorage): Response
    {
        $shoppingCart = $cartSessionStorage->getShoppingCart();

        return $this->render('card/index.html.twig', [
            'shoppingCart' => $shoppingCart,
            'amount' => $cartSessionStorage->getNumberOfProductInCart(),
            'totalPrice' => $cartSessionStorage->getTotalPrice(),
        ]);
    }

    #[Route('/cart/empty', name: 'app_cart_empty')]
    public function empty(CartSessionStorage $cartSessionStorage): Response
    {
        $shoppingCart = $cartSessionStorage->getShoppingCart();

        return $this->render('card/index.html.twig', [
            'shoppingCart' => $shoppingCart,
            'amount' => $cartSessionStorage->getNumberOfProductInCart(),
            'totalPrice' => $cartSessionStorage->getTotalPrice(),
        ]);
    }

    #[Route('/cart/remove/{id}', name: 'app_remove_shopping_cart')]
    public function remove(CartSessionStorage $cartSessionStorage, int $id): Response
    {
       $cartSessionStorage->removeProductFromCart($id);

        return $this->redirectToRoute('app_main');
    }

}
