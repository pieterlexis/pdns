#ifndef BOOST_TEST_DYN_LINK
#define BOOST_TEST_DYN_LINK
#endif

#define BOOST_TEST_NO_MAIN

#include <boost/test/unit_test.hpp>
#include "qtype.hh"

using namespace boost;

BOOST_AUTO_TEST_SUITE(test_qtype_hh)
BOOST_AUTO_TEST_CASE(deleg)
{
  BOOST_CHECK(!QType::isDelegationType(QType(0xF000 - 1)));
  BOOST_CHECK(QType::isDelegationType(QType(0xF000)));
  BOOST_CHECK(QType::isDelegationType(QType(0xF1FF)));
  BOOST_CHECK(!QType::isDelegationType(QType(0xF1FF + 1)));

  BOOST_CHECK(!QType::isNsOmittingDelegationType(0xF000-1));
  BOOST_CHECK(QType::isNsOmittingDelegationType(0xF000));
  BOOST_CHECK(QType::isNsOmittingDelegationType(0xF07F));
  BOOST_CHECK(!QType::isNsOmittingDelegationType(0xF07F+1));

  BOOST_CHECK(!QType::isNsPreservingDelegationType(0xF080-1));
  BOOST_CHECK(QType::isNsPreservingDelegationType(0xF080));
  BOOST_CHECK(QType::isNsPreservingDelegationType(0xF0FF));
  BOOST_CHECK(!QType::isNsPreservingDelegationType(0xF0FF+1));

  BOOST_CHECK(!QType::isOnDemandDelegationType(0xF100-1));
  BOOST_CHECK(QType::isOnDemandDelegationType(0xF100));
  BOOST_CHECK(QType::isOnDemandDelegationType(0xF1FF));
  BOOST_CHECK(!QType::isOnDemandDelegationType(0xF1FF+1));

  BOOST_CHECK(QType::createsDelegation(QType::nsOmittingDelegationTypesLowerBound));
  BOOST_CHECK(QType::createsDelegation(QType::nsOmittingDelegationTypesUpperBound));
  BOOST_CHECK(!QType::createsDelegation(QType::nsPreservingDelegationTypesLowerBound));
  BOOST_CHECK(!QType::createsDelegation(QType::nsPreservingDelegationTypesUpperBound));
  BOOST_CHECK(!QType::createsDelegation(QType::onDemandDelegationTypesLowerBound));
  BOOST_CHECK(!QType::createsDelegation(QType::onDemandDelegationTypesUpperBound));

  BOOST_CHECK(QType::createsDelegation(QType::NS));
}
BOOST_AUTO_TEST_SUITE_END()
