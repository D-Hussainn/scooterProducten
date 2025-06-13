<?php

namespace App\Controller;

use App\Entity\Products;
use App\Repository\ProductsRepository;
use App\Storage\CartSessionStorage;
use Doctrine\ORM\EntityManagerInterface;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Annotation\Route;

class ProductsController extends AbstractController
{
    #[Route('/products/{category_id}', name: 'app_products')]
    public function products(EntityManagerInterface $entityManager, $category_id, CartSessionStorage $cartSessionStorage, ProductsRepository $productsRepository): Response
    {
        $products = $entityManager->getRepository(Products::class)->findBy(['categoryId' =>  $category_id]);
        $shoppingCart = $cartSessionStorage->getShoppingCart();
        return $this->render('products/products.html.twig', [
            'products' => $products,
            'category_id' => $category_id,
            'shoppingCart'=>$shoppingCart,
        ]);
    }
}


