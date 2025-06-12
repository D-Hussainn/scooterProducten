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

        if ($this->getUser()) {
            $user = $this->getUser(); // Get logged-in user

            // Set form data to logged-in user's info
            $form->get('firstName')->setData($user->getFirstName());
            $form->get('lastName')->setData($user->getLastName());
            $form->get('phoneNumber')->setData($user->getPhoneNumber());
            $form->get('email')->setData($user->getEmail());
            $form->get('address')->setData($user->getAddress());
            $form->get('zipp_code')->setData($user->getZipCode());
        }

        return $this->render('checkout/index.html.twig', [
            'form' => $form->createView(),
            'shopping_cart' => $shoppingCart,
        ]);
    }
}
