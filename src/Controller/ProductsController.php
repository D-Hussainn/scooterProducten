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
    #[Route('/products/{id}', name: 'app_products')]
    public function products(EntityManagerInterface $entityManager, $id): Response
    {
        $products = $entityManager->getRepository(Products::class)->findBy(['id' => $id]);

        return $this->render('products/products.html.twig', [
            'products' => $products,
            'id' => $id,
        ]);
    }
}


