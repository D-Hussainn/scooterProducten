<?php

namespace App\Controller;

use App\Entity\Products;
use App\Repository\ProductsRepository;
use App\Storage\CartSessionStorage;
use Doctrine\ORM\EntityManagerInterface;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Annotation\Route;

class ProductDetailController extends AbstractController
{
    #[Route('/product/detail/{id}', name: 'app_product_detail')]
    public function index(EntityManagerInterface $entityManager, $id, CartSessionStorage $cartSessionStorage, ProductsRepository $productsRepository): Response
    {
        $productdetails = $entityManager->getRepository(Products::class)->findBy(['id' =>  $id]);
        $shoppingCart = $cartSessionStorage->getShoppingCart();
        return $this->render('product_detail/admin.html.twig', [
            'productdetails' => $productdetails,
            'id' => $id,
            'shoppingCart'=>$shoppingCart,
        ]);
    }
}
