<?php

namespace App\Controller;

use App\Entity\Products;
use Doctrine\ORM\EntityManagerInterface;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Request;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Annotation\Route;

class ProductsController extends AbstractController
{
    #[Route('/products/{category_id}', name: 'app_products')]
    public function products(EntityManagerInterface $entityManager, $category_id): Response
    {
        $products = $entityManager->getRepository(Products::class)->findBy(['categoryId' =>  $category_id]);

        return $this->render('products/products.html.twig', [
            'products' => $products,
            'category_id' => $category_id,
        ]);
    }
}


