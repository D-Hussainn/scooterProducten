<?php

namespace App\Controller;

use App\Storage\CartSessionStorage;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Annotation\Route;

class ProductAddController extends AbstractController
{
    #[Route('/product/add/{id}', name: 'app_product_add')]
    public function index(CartSessionStorage $cartSessionStorage, int $id): Response
    {
        $cartSessionStorage->addProductToCart($id);
        return $this->redirectToRoute('app_main');
    }
}
