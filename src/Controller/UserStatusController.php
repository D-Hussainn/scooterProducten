<?php

namespace App\Controller;

use App\Entity\Purchase;
use App\Repository\ProductsRepository;
use App\Storage\CartSessionStorage;
use Doctrine\ORM\EntityManagerInterface;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Request;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Annotation\Route;

class UserStatusController extends AbstractController
{
    #[Route('/user/status', name: 'app_user_status')]
    public function index(EntityManagerInterface $entityManager ,Request $request, CartSessionStorage $cartSessionStorage, ProductsRepository $productsRepository): Response
    {
        $orders = $entityManager->getRepository(Purchase::class)->findAll();


        $shoppingCart = $cartSessionStorage->getShoppingCart();
        return $this->render('user_status/user_status.html.twig', [
            'controller_name' => 'UserStatusController',
            'shoppingCart'=>$shoppingCart,
            'orders'=>$orders,
            'products' => $productsRepository->findAll(),

        ]);
    }
}
