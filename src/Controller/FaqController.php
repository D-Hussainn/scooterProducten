<?php

namespace App\Controller;

use App\Repository\ProductsRepository;
use App\Storage\CartSessionStorage;
use Doctrine\ORM\EntityManagerInterface;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Request;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Annotation\Route;

class FaqController extends AbstractController
{
    #[Route('/faq', name: 'app_faq')]
    public function index(EntityManagerInterface $entityManager ,Request $request, CartSessionStorage $cartSessionStorage, ProductsRepository $productsRepository): Response
    {
        $shoppingCart = $cartSessionStorage->getShoppingCart();

        return $this->render('faq/index.html.twig', [
            'shoppingCart'=>$shoppingCart,
        ]);
    }
}
