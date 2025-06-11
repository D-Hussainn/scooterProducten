<?php

namespace App\Controller;

use App\Form\CheckoutType;
use Doctrine\ORM\EntityManagerInterface;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Request;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\HttpFoundation\Session\SessionInterface;
use Symfony\Component\Routing\Annotation\Route;

class CheckoutController extends AbstractController
{
    #[Route('/checkout', name: 'app_checkout')]
    public function index(Request $request, SessionInterface $session, EntityManagerInterface $em): Response
    {

        // Clear shopping cart after purchase
        $session->set('shopping_cart', []);

        // Retrieve shopping cart items from session
        $shoppingCart = $session->get('shopping_cart', []);


        // Create the checkout form
        $form = $this->createForm(CheckoutType::class);

        return $this->render('checkout/index.html.twig', [
            'form' => $form->createView(),
            'shopping_cart' => $shoppingCart,
        ]);
    }
}
